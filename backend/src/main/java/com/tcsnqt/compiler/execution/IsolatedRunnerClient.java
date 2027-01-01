package com.tcsnqt.compiler.execution;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.tcsnqt.compiler.config.ExecutionProperties;
import org.springframework.stereotype.Component;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.*;

/**
 * HTTP client for the standalone Judge0-compatible isolated execution engine.
 * Candidate code NEVER runs inside the Spring Boot JVM.
 */
@Component
public class IsolatedRunnerClient implements CodeExecutionEngine {

    private final HttpClient httpClient;
    private final ObjectMapper objectMapper;
    private final ExecutionProperties.IsolatedRunnerProps props;

    public IsolatedRunnerClient(
            HttpClient httpClient,
            ObjectMapper objectMapper,
            ExecutionProperties properties
    ) {
        this.httpClient = httpClient;
        this.objectMapper = objectMapper;
        this.props = properties.getIsolatedRunner();
    }

    @Override
    public String modeName() {
        return "isolated-runner";
    }

    @Override
    public SingleExecutionResult executeSingle(SingleExecutionRequest request) {
        try {
            Map<String, Object> body = new LinkedHashMap<>();
            body.put("source_code", request.sourceCode());
            body.put("language_id", request.languageId());
            body.put("language_key", request.languageKey());
            body.put("stdin", request.stdin() == null ? "" : request.stdin());
            body.put("cpu_time_limit", request.cpuTimeLimitSec());
            body.put("wall_time_limit", request.wallTimeLimitSec());
            body.put("memory_limit", request.memoryLimitKb());
            body.put("enable_network", false);

            JsonNode json = postJson("/submissions?wait=true&base64_encoded=false", body);
            int statusId = json.path("status").path("id").asInt(13);
            String statusDesc = json.path("status").path("description").asText("Unknown");
            String stderr = textOrEmpty(json, "stderr");
            String verdict = json.hasNonNull("verdict")
                    ? json.get("verdict").asText()
                    : OutputComparator.mapJudge0StatusToVerdict(statusId, stderr, request.languageKey());

            return new SingleExecutionResult(
                    verdict,
                    statusId,
                    statusDesc,
                    textOrEmpty(json, "stdout"),
                    stderr,
                    textOrEmpty(json, "compile_output"),
                    textOrEmpty(json, "message"),
                    json.path("time_ms").asDouble(0.0),
                    json.path("wall_time_ms").asDouble(0.0),
                    json.path("compile_time_ms").asDouble(0.0),
                    json.path("memory_kb").asInt(0),
                    json.hasNonNull("exit_code") ? json.get("exit_code").asInt() : null,
                    modeName(),
                    json.path("isolation_mode").asText("sandbox"),
                    json.path("truncated").asBoolean(false)
            );
        } catch (Exception ex) {
            throw new ExecutionEngineException("Isolated execution engine error: " + ex.getMessage(), ex);
        }
    }

    @Override
    public BatchExecutionResult evaluateBatch(BatchExecutionRequest request) {
        try {
            List<Map<String, Object>> cases = new ArrayList<>();
            for (TestCasePayload tc : request.testCases()) {
                Map<String, Object> m = new LinkedHashMap<>();
                m.put("case_number", tc.caseNumber());
                m.put("stdin", tc.stdin());
                m.put("expected_output", tc.expectedOutput());
                cases.add(m);
            }

            Map<String, Object> body = new LinkedHashMap<>();
            body.put("source_code", request.sourceCode());
            body.put("language_id", request.languageId());
            body.put("language_key", request.languageKey());
            body.put("cpu_time_limit", request.cpuTimeLimitSec());
            body.put("wall_time_limit", request.wallTimeLimitSec());
            body.put("memory_limit", request.memoryLimitKb());
            body.put("comparison_mode", request.comparisonMode());
            body.put("enable_network", false);
            body.put("test_cases", cases);

            JsonNode json = postJson("/submissions/batch-eval", body);
            List<BatchCaseOutcome> outcomes = new ArrayList<>();
            for (JsonNode row : json.path("results")) {
                outcomes.add(new BatchCaseOutcome(
                        row.path("case_number").asInt(),
                        row.path("verdict").asText("Runtime Error"),
                        row.path("time_ms").asDouble(0.0),
                        row.path("memory_kb").asInt(0),
                        row.hasNonNull("exit_code") ? row.get("exit_code").asInt() : null
                ));
            }

            return new BatchExecutionResult(
                    json.path("verdict").asText("Runtime Error"),
                    json.path("passed_count").asInt(0),
                    json.path("total_count").asInt(request.testCases().size()),
                    textOrEmpty(json, "compile_output"),
                    textOrEmpty(json, "stderr"),
                    json.path("compile_time_ms").asDouble(0.0),
                    json.path("max_time_ms").asDouble(0.0),
                    json.path("total_time_ms").asDouble(0.0),
                    json.path("max_memory_kb").asInt(0),
                    modeName(),
                    json.path("isolation_mode").asText("sandbox"),
                    json.path("reused_compilation").asBoolean(true),
                    outcomes
            );
        } catch (Exception ex) {
            throw new ExecutionEngineException("Batch evaluation failed on execution engine: " + ex.getMessage(), ex);
        }
    }

    @Override
    @SuppressWarnings("unchecked")
    public Map<String, Object> health() {
        try {
            HttpRequest.Builder builder = HttpRequest.newBuilder()
                    .uri(URI.create(trimSlash(props.getBaseUrl()) + "/health"))
                    .timeout(Duration.ofSeconds(5))
                    .GET();
            if (props.getAuthToken() != null && !props.getAuthToken().isBlank()) {
                builder.header("X-Engine-Token", props.getAuthToken().trim());
            }
            HttpResponse<String> response = httpClient.send(builder.build(), HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            if (response.statusCode() >= 200 && response.statusCode() < 300) {
                return objectMapper.readValue(response.body(), Map.class);
            }
            return Map.of("status", "DOWN", "httpStatus", response.statusCode());
        } catch (Exception ex) {
            return Map.of("status", "DOWN", "error", ex.getMessage());
        }
    }

    private JsonNode postJson(String pathAndQuery, Map<String, Object> payload) throws Exception {
        String serialized = objectMapper.writeValueAsString(payload);
        HttpRequest.Builder builder = HttpRequest.newBuilder()
                .uri(URI.create(trimSlash(props.getBaseUrl()) + pathAndQuery))
                .timeout(Duration.ofSeconds(Math.max(10, props.getTimeoutSeconds())))
                .header("Content-Type", "application/json")
                .header("Accept", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(serialized, StandardCharsets.UTF_8));

        if (props.getAuthToken() != null && !props.getAuthToken().isBlank()) {
            builder.header("X-Engine-Token", props.getAuthToken().trim());
        }

        HttpResponse<String> response = httpClient.send(builder.build(), HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
        if (response.statusCode() < 200 || response.statusCode() >= 300) {
            throw new ExecutionEngineException("Execution engine returned HTTP " + response.statusCode() + ": " + response.body());
        }
        return objectMapper.readTree(response.body());
    }

    private String textOrEmpty(JsonNode node, String field) {
        JsonNode child = node.get(field);
        return (child == null || child.isNull()) ? "" : child.asText("");
    }

    private String trimSlash(String url) {
        return url.endsWith("/") ? url.substring(0, url.length() - 1) : url;
    }

    public static class ExecutionEngineException extends RuntimeException {
        public ExecutionEngineException(String message) { super(message); }
        public ExecutionEngineException(String message, Throwable cause) { super(message, cause); }
    }
}
