package com.tcsnqt.compiler.execution;

import java.util.List;
import java.util.Map;

public interface CodeExecutionEngine {

    record SingleExecutionRequest(
            String languageKey,
            int languageId,
            String sourceCode,
            String stdin,
            double cpuTimeLimitSec,
            double wallTimeLimitSec,
            int memoryLimitKb
    ) {}

    record SingleExecutionResult(
            String verdict,
            int statusId,
            String statusDescription,
            String stdout,
            String stderr,
            String compileOutput,
            String message,
            double timeMs,
            double wallTimeMs,
            double compileTimeMs,
            int memoryKb,
            Integer exitCode,
            String engineMode,
            String isolationMode,
            boolean truncated
    ) {}

    record TestCasePayload(
            int caseNumber,
            String stdin,
            String expectedOutput
    ) {}

    record BatchExecutionRequest(
            String languageKey,
            int languageId,
            String sourceCode,
            List<TestCasePayload> testCases,
            double cpuTimeLimitSec,
            double wallTimeLimitSec,
            int memoryLimitKb,
            String comparisonMode
    ) {}

    record BatchCaseOutcome(
            int caseNumber,
            String verdict,
            double timeMs,
            int memoryKb,
            Integer exitCode
    ) {}

    record BatchExecutionResult(
            String verdict,
            int passedCount,
            int totalCount,
            String compileOutput,
            String stderr,
            double compileTimeMs,
            double maxTimeMs,
            double totalTimeMs,
            int maxMemoryKb,
            String engineMode,
            String isolationMode,
            boolean reusedCompilation,
            List<BatchCaseOutcome> results
    ) {}

    String modeName();

    SingleExecutionResult executeSingle(SingleExecutionRequest request);

    BatchExecutionResult evaluateBatch(BatchExecutionRequest request);

    Map<String, Object> health();
}
