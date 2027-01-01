package com.tcsnqt.compiler.service;

import com.tcsnqt.compiler.config.ExecutionProperties;
import com.tcsnqt.compiler.domain.Question;
import com.tcsnqt.compiler.dto.ApiDtos.ExecuteRequestDto;
import com.tcsnqt.compiler.dto.ApiDtos.ExecuteResponseDto;
import com.tcsnqt.compiler.dto.ApiDtos.LanguageDto;
import com.tcsnqt.compiler.execution.CodeExecutionEngine;
import com.tcsnqt.compiler.execution.CodeExecutionEngine.SingleExecutionRequest;
import com.tcsnqt.compiler.execution.CodeExecutionEngine.SingleExecutionResult;
import com.tcsnqt.compiler.execution.ExecutionRouter;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.List;
import java.util.Map;

@Service
public class ExecutionService {
    private final QuestionService questionService;
    private final ExecutionRouter executionRouter;
    private final ExecutionProperties executionProperties;

    public ExecutionService(
            QuestionService questionService,
            ExecutionRouter executionRouter,
            ExecutionProperties executionProperties
    ) {
        this.questionService = questionService;
        this.executionRouter = executionRouter;
        this.executionProperties = executionProperties;
    }

    public List<LanguageDto> supportedLanguages() {
        return executionProperties.getLanguages().entrySet().stream()
                .map(e -> new LanguageDto(
                        e.getKey(),
                        e.getValue().getId(),
                        e.getValue().getName(),
                        e.getValue().getMonaco(),
                        e.getValue().getExtension()
                ))
                .toList();
    }

    public ExecutionProperties.LanguageProps resolveLanguage(String key) {
        ExecutionProperties.LanguageProps props = executionProperties.getLanguages().get(key);
        if (props == null) {
            throw new IllegalArgumentException("Unsupported language: " + key);
        }
        return props;
    }

    public ExecuteResponseDto runCustomInput(ExecuteRequestDto request) {
        if (request.sourceCode().isBlank()) {
            throw new IllegalArgumentException("Code editor is empty. Write your complete standalone program before clicking Run Code.");
        }
        Question question = questionService.getQuestionOrThrow(request.questionId());
        ExecutionProperties.LanguageProps lang = resolveLanguage(request.language());
        CodeExecutionEngine engine = executionRouter.activeEngine();

        double cpuLimitSec = Math.max(0.5, question.getTimeLimitMs() / 1000.0);
        double wallLimitSec = Math.max(cpuLimitSec + 2.5, 5.0);
        // Preserve EXACT custom input bytes (spaces, tabs, newlines) without trimming!
        String exactStdin = request.customInput() == null ? "" : request.customInput();

        SingleExecutionResult result = engine.executeSingle(new SingleExecutionRequest(
                request.language(),
                lang.getId(),
                request.sourceCode(),
                exactStdin,
                cpuLimitSec,
                wallLimitSec,
                question.getMemoryLimitKb()
        ));

        return new ExecuteResponseDto(
                result.verdict(),
                result.statusId(),
                result.statusDescription(),
                result.stdout(),
                result.stderr(),
                result.compileOutput(),
                result.message(),
                result.timeMs(),
                result.wallTimeMs(),
                result.compileTimeMs(),
                result.memoryKb(),
                result.exitCode(),
                request.language(),
                lang.getId(),
                question.getTimeLimitMs(),
                question.getMemoryLimitKb(),
                result.engineMode(),
                result.isolationMode(),
                result.truncated(),
                Instant.now()
        );
    }

    public Map<String, Object> engineHealth() {
        return executionRouter.activeEngine().health();
    }
}
