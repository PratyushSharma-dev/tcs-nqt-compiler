package com.tcsnqt.compiler.execution;

import com.tcsnqt.compiler.config.ExecutionProperties;
import org.springframework.stereotype.Component;

@Component
public class ExecutionRouter {
    private final ExecutionProperties properties;
    private final IsolatedRunnerClient isolatedRunnerClient;
    private final Judge0ExecutionClient judge0ExecutionClient;

    public ExecutionRouter(
            ExecutionProperties properties,
            IsolatedRunnerClient isolatedRunnerClient,
            Judge0ExecutionClient judge0ExecutionClient
    ) {
        this.properties = properties;
        this.isolatedRunnerClient = isolatedRunnerClient;
        this.judge0ExecutionClient = judge0ExecutionClient;
    }

    public CodeExecutionEngine activeEngine() {
        if ("judge0".equalsIgnoreCase(properties.getMode())) {
            return judge0ExecutionClient;
        }
        return isolatedRunnerClient;
    }
}
