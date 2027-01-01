package com.tcsnqt.compiler.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.util.LinkedHashMap;
import java.util.Map;

@ConfigurationProperties(prefix = "app.execution")
public class ExecutionProperties {
    private String mode = "isolated-runner";
    private IsolatedRunnerProps isolatedRunner = new IsolatedRunnerProps();
    private Judge0Props judge0 = new Judge0Props();
    private Map<String, LanguageProps> languages = new LinkedHashMap<>();

    public String getMode() {
        return mode;
    }

    public void setMode(String mode) {
        this.mode = mode;
    }

    public IsolatedRunnerProps getIsolatedRunner() {
        return isolatedRunner;
    }

    public void setIsolatedRunner(IsolatedRunnerProps isolatedRunner) {
        this.isolatedRunner = isolatedRunner;
    }

    public Judge0Props getJudge0() {
        return judge0;
    }

    public void setJudge0(Judge0Props judge0) {
        this.judge0 = judge0;
    }

    public Map<String, LanguageProps> getLanguages() {
        return languages;
    }

    public void setLanguages(Map<String, LanguageProps> languages) {
        this.languages = languages;
    }

    public static class IsolatedRunnerProps {
        private String baseUrl = "http://127.0.0.1:2358";
        private String authToken = "";
        private int timeoutSeconds = 45;

        public String getBaseUrl() {
            return baseUrl;
        }

        public void setBaseUrl(String baseUrl) {
            this.baseUrl = baseUrl;
        }

        public String getAuthToken() {
            return authToken;
        }

        public void setAuthToken(String authToken) {
            this.authToken = authToken;
        }

        public int getTimeoutSeconds() {
            return timeoutSeconds;
        }

        public void setTimeoutSeconds(int timeoutSeconds) {
            this.timeoutSeconds = timeoutSeconds;
        }
    }

    public static class Judge0Props {
        private String baseUrl = "http://localhost:2358";
        private String authToken = "";
        private String rapidapiKey = "";
        private String rapidapiHost = "judge0-ce.p.rapidapi.com";
        private int timeoutSeconds = 30;
        private long pollIntervalMs = 400;
        private int maxPollAttempts = 40;

        public String getBaseUrl() {
            return baseUrl;
        }

        public void setBaseUrl(String baseUrl) {
            this.baseUrl = baseUrl;
        }

        public String getAuthToken() {
            return authToken;
        }

        public void setAuthToken(String authToken) {
            this.authToken = authToken;
        }

        public String getRapidapiKey() {
            return rapidapiKey;
        }

        public void setRapidapiKey(String rapidapiKey) {
            this.rapidapiKey = rapidapiKey;
        }

        public String getRapidapiHost() {
            return rapidapiHost;
        }

        public void setRapidapiHost(String rapidapiHost) {
            this.rapidapiHost = rapidapiHost;
        }

        public int getTimeoutSeconds() {
            return timeoutSeconds;
        }

        public void setTimeoutSeconds(int timeoutSeconds) {
            this.timeoutSeconds = timeoutSeconds;
        }

        public long getPollIntervalMs() {
            return pollIntervalMs;
        }

        public void setPollIntervalMs(long pollIntervalMs) {
            this.pollIntervalMs = pollIntervalMs;
        }

        public int getMaxPollAttempts() {
            return maxPollAttempts;
        }

        public void setMaxPollAttempts(int maxPollAttempts) {
            this.maxPollAttempts = maxPollAttempts;
        }
    }

    public static class LanguageProps {
        private int id;
        private String name;
        private String monaco;
        private String extension;

        public int getId() {
            return id;
        }

        public void setId(int id) {
            this.id = id;
        }

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }

        public String getMonaco() {
            return monaco;
        }

        public void setMonaco(String monaco) {
            this.monaco = monaco;
        }

        public String getExtension() {
            return extension;
        }

        public void setExtension(String extension) {
            this.extension = extension;
        }
    }
}
