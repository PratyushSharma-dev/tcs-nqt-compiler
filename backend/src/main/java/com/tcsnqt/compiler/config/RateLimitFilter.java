package com.tcsnqt.compiler.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.time.Instant;
import java.util.ArrayDeque;
import java.util.Deque;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Simple in-memory sliding-window rate limiter protecting execution endpoints
 * (`/api/execute` and `/api/submissions`).
 */
@Component
public class RateLimitFilter extends OncePerRequestFilter {

    private static final long WINDOW_MS = 60_000L;

    private final int runPerMinute;
    private final int submitPerMinute;
    private final ObjectMapper objectMapper;
    private final ConcurrentHashMap<String, Deque<Long>> buckets = new ConcurrentHashMap<>();

    public RateLimitFilter(
            @Value("${app.rate-limit.run-per-minute:30}") int runPerMinute,
            @Value("${app.rate-limit.submit-per-minute:15}") int submitPerMinute,
            ObjectMapper objectMapper
    ) {
        this.runPerMinute = Math.max(1, runPerMinute);
        this.submitPerMinute = Math.max(1, submitPerMinute);
        this.objectMapper = objectMapper;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {
        if (!"POST".equalsIgnoreCase(request.getMethod())) {
            filterChain.doFilter(request, response);
            return;
        }

        String path = request.getRequestURI();
        int limit;
        String bucketType;
        if ("/api/execute".equals(path)) {
            limit = runPerMinute;
            bucketType = "run";
        } else if ("/api/submissions".equals(path)) {
            limit = submitPerMinute;
            bucketType = "submit";
        } else {
            filterChain.doFilter(request, response);
            return;
        }

        String clientKey = bucketType + ":" + resolveClientKey(request);
        long now = System.currentTimeMillis();
        Deque<Long> timestamps = buckets.computeIfAbsent(clientKey, k -> new ArrayDeque<>());

        boolean allowed;
        long retryAfterSec = 1;
        synchronized (timestamps) {
            while (!timestamps.isEmpty() && now - timestamps.peekFirst() >= WINDOW_MS) {
                timestamps.pollFirst();
            }
            if (timestamps.size() < limit) {
                timestamps.addLast(now);
                allowed = true;
            } else {
                long oldest = timestamps.peekFirst() != null ? timestamps.peekFirst() : now;
                retryAfterSec = Math.max(1, (WINDOW_MS - (now - oldest) + 999) / 1000);
                allowed = false;
            }
        }

        if (!allowed) {
            response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
            response.setHeader("Retry-After", String.valueOf(retryAfterSec));
            response.setContentType(MediaType.APPLICATION_JSON_VALUE);
            objectMapper.writeValue(response.getWriter(), Map.of(
                    "error", "Rate limit exceeded. Please wait " + retryAfterSec + "s before retrying.",
                    "timestamp", Instant.now().toString()
            ));
            return;
        }

        filterChain.doFilter(request, response);
    }

    private String resolveClientKey(HttpServletRequest request) {
        String forwarded = request.getHeader("X-Forwarded-For");
        if (forwarded != null && !forwarded.isBlank()) {
            return forwarded.split(",")[0].trim();
        }
        return request.getRemoteAddr() != null ? request.getRemoteAddr() : "unknown";
    }
}
