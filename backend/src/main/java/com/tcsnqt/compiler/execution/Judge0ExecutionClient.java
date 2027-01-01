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
 * Official Judge0 CE / self-hosted Judge0 / RapidAPI Judge0 client.
 * Uses base64_encoded=true so exact whitespace, tabs, CRLF, and Unicode stdin/stdout are preserved.
 */
@Component
public class Judge0ExecutionClient implements CodeExecutionEngine {

    private final HttpClient httpClient;
    private final ObjectMapper objectMapper;
    private final ExecutionProperties.Judge0Props props;

    public Judge0ExecutionClient(
            HttpClient httpClient,
            ObjectMapper objectMapper,
            ExecutionProperties properties
    ) {
        this.httpClient = httpClient;
        this.objectMapper = objectMapper;
        this.props = properties.getJudge0();
    }

    @Override
    public String modeName() {
        return "judge0";
    }

    @Override
    public SingleExecutionResult executeSingle(SingleExecutionRequest request) {
        try {
            Map<String, Object> body = new LinkedHashMap<>();
            body.put("source_code", b64Encode(request.sourceCode()));
            body.put("language_id", request.languageId());
            body.put("stdin", b64Encode(request.stdin() == null ? "" : request.stdin()));
            body.put("cpu_time_limit", request.cpuTimeLimitSec());
            body.put("wall_time_limit", request.wallTimeLimitSec());
            body.put("memory_limit", request.memoryLimitKb());
            body.put("max_processes_and_or_threads", "java".equals(request.languageKey()) ? 128 : 64);
            body.put("enable_network", false);

            JsonNode result = submitAndWait(body);
            int statusId = result.path("status").path("id").asInt(13);
            String statusDesc = result.path("status").path("description").asText("Unknown");
            String stdout = b64Decode(result, "stdout");
            String stderr = b64Decode(result, "stderr");
            String compileOut = b64Decode(result, "compile_output");
            String message = b64Decode(result, "message");
            double timeSec = parseDoubleSafe(result.path("time").asText("0"));
            double timeMs = timeSec * 1000.0;
            int memoryKb = result.path("memory").asInt(0);
            String verdict = OutputComparator.mapJudge0StatusToVerdict(statusId, stderr, request.languageKey());

            return new SingleExecutionResult(
                    verdict,
                    statusId,
                    statusDesc,
                    stdout,
                    stderr,
                    compileOut,
                    message,
                    timeMs,
                    timeMs,
                    0.0,
                    memoryKb,
                    result.hasNonNull("exit_code") ? result.get("exit_code").asInt() : null,
                    modeName(),
                    "judge0-isolate",
                    false
            );
        } catch (Exception ex) {
            throw new IsolatedRunnerClient.ExecutionEngineException("Judge0 execution failed: " + ex.getMessage(), ex);
        }
    }

    @Override
    public BatchExecutionResult evaluateBatch(BatchExecutionRequest request) {
        List<BatchCaseOutcome> outcomes = new ArrayList<>();
        int passed = 0;
        String overallVerdict = "Accepted";
        String compileOutput = "";
        String firstStderr = "";
        double maxTimeMs = 0.0;
        double totalTimeMs = 0.0;
        int maxMemoryKb = 0;

        for (TestCasePayload tc : request.testCases()) {
            SingleExecutionResult res = executeSingle(new SingleExecutionRequest(
                    request.languageKey(),
                    request.languageId(),
                    request.sourceCode(),
                    tc.stdin(),
                    request.cpuTimeLimitSec(),
                    request.wallTimeLimitSec(),
                    request.memoryLimitKb()
            ));

            if ("Compilation Error".equals(res.verdict())) {
                return new BatchExecutionResult(
                        "Compilation Error",
                        0,
                        request.testCases().size(),
                        res.compileOutput(),
                        res.stderr(),
                        res.compileTimeMs(),
                        0.0,
                        0.0,
                        0,
                        modeName(),
                        "judge0-isolate",
                        false,
                        List.of()
                );
            }

            String caseVerdict;
            if ("Accepted".equals(res.verdict())) {
                if (OutputComparator.matches(res.stdout(), tc.expectedOutput(), request.comparisonMode())) {
                    caseVerdict = "Accepted";
                    passed++;
                } else {
                    caseVerdict = "Wrong Answer";
                }
            } else {
                caseVerdict = res.verdict();
            }

            if ("Accepted".equals(overallVerdict) && !"Accepted".equals(caseVerdict)) {
                overallVerdict = caseVerdict;
            }
            if (firstStderr.isEmpty() && !res.stderr().isEmpty()) {
                firstStderr = res.stderr();
            }
            if (compileOutput.isEmpty() && !res.compileOutput().isEmpty()) {
                compileOutput = res.compileOutput();
            }

            maxTimeMs = Math.max(maxTimeMs, res.timeMs());
            totalTimeMs += res.timeMs();
            maxMemoryKb = Math.max(maxMemoryKb, res.memoryKb());
            outcomes.add(new BatchCaseOutcome(tc.caseNumber(), caseVerdict, res.timeMs(), res.memoryKb(), res.exitCode()));
        }

        return new BatchExecutionResult(
                overallVerdict,
                passed,
                request.testCases().size(),
                compileOutput,
                firstStderr,
                0.0,
                maxTimeMs,
                totalTimeMs,
                maxMemoryKb,
                modeName(),
                "judge0-isolate",
                false,
                outcomes
        );
    }

    @Override
    public Map<String, Object> health() {
        try {
            HttpRequest.Builder builder = HttpRequest.newBuilder()
                    .uri(URI.create(trimSlash(props.getBaseUrl()) + "/languages"))
                    .timeout(Duration.ofSeconds(5))
                    .GET();
            applyHeaders(builder);
            HttpResponse<String> response = httpClient.send(builder.build(), HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            if (response.statusCode() >= 200 && response.statusCode() < 300) {
                return Map.of("status", "UP", "engine", "judge0", "baseUrl", props.getBaseUrl());
            }
            return Map.of("status", "DOWN", "engine", "judge0", "httpStatus", response.statusCode());
        } catch (Exception ex) {
            return Map.of("status", "DOWN", "engine", "judge0", "error", ex.getMessage());
        }
    }

    private JsonNode submitAndWait(Map<String, Object> body) throws Exception {
        String url = trimSlash(props.getBaseUrl()) + "/submissions?base64_encoded=true&wait=true";
        HttpRequest.Builder builder = HttpRequest.newBuilder()
                .uri(URI.create(url))
                .timeout(Duration.ofSeconds(Math.max(10, props.getTimeoutSeconds())))
                .header("Content-Type", "application/json")
                .header("Accept", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(objectMapper.writeValueAsString(body), StandardCharsets.UTF_8));
        applyHeaders(builder);

        HttpResponse<String> response = httpClient.send(builder.build(), HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
        if (response.statusCode() < 200 || response.statusCode() >= 300) {
            throw new IllegalStateException("Judge0 HTTP " + response.statusCode() + ": " + response.body());
        }
        JsonNode json = objectMapper.readTree(response.body());
        int statusId = json.path("status").path("id").asInt(0);
        if (statusId >= 3 || !json.hasNonNull("token")) {
            return json;
        }

        // Poll async queue when Judge0 queues the submission (In Queue=1, Processing=2)
        String token = json.get("token").asText();
        for (int i = 0; i < props.getMaxPollAttempts(); i++) {
            Thread.sleep(Math.max(150, props.getPollIntervalMs()));
            HttpRequest.Builder getReq = HttpRequest.newBuilder()
                    .uri(URI.create(trimSlash(props.getBaseUrl()) + "/submissions/" + token + "?base64_encoded=true"))
                    .timeout(Duration.ofSeconds(10))
                    .GET();
            applyHeaders(getReq);
            HttpResponse<String> pollResp = httpClient.send(getReq.build(), HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            JsonNode pollJson = objectMapper.readTree(pollResp.body());
            if (pollJson.path("status").path("id").asInt(0) >= 3) {
                return pollJson;
            }
        }
        throw new IllegalStateException("Timed out polling Judge0 submission token " + token);
    }

    private void applyHeaders(HttpRequest.Builder builder) {
        if (props.getAuthToken() != null && !props.getAuthToken().isBlank()) {
            builder.header("X-Auth-Token", props.getAuthToken().trim());
        }
        if (props.getRapidapiKey() != null && !props.getRapidapiKey().isBlank()) {
            builder.header("X-RapidAPI-Key", props.getRapidapiKey().trim());
            builder.header("X-RapidAPI-Host", props.getRapidapiHost().trim());
        }
    }

    private String b64Encode(String raw) {
        return Base64.getEncoder().encodeToString(raw.getBytes(StandardCharsets.UTF_8));
    }

    private String b64Decode(JsonNode node, String field) {
        JsonNode child = node.get(field);
        if (child == null || child.isNull()) return "";
        String val = child.asText("");
        if (val.isEmpty()) return "";
        try {
            return new String(Base64.getDecoder().decode(val.replaceAll("\\s+", "")), StandardCharsets.UTF_8);
        } catch (IllegalArgumentException ex) {
            return val;
        }
    }

    private double parseDoubleSafe(String s) {
        try {
            return Double.parseDouble(s);
        } catch (Exception ex) {
            return 0.0;
        }
    }

    private String trimSlash(String url) {
        return url.endsWith("/") ? url.substring(0, url.length() - 1) : url;
    }
}
