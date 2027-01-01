package com.tcsnqt.compiler.controller;

import com.tcsnqt.compiler.dto.ApiDtos.ExecuteRequestDto;
import com.tcsnqt.compiler.dto.ApiDtos.ExecuteResponseDto;
import com.tcsnqt.compiler.dto.ApiDtos.SubmissionResponseDto;
import com.tcsnqt.compiler.dto.ApiDtos.SubmitRequestDto;
import com.tcsnqt.compiler.service.ExecutionService;
import com.tcsnqt.compiler.service.SubmissionService;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api")
public class ExecutionController {
    private final ExecutionService executionService;
    private final SubmissionService submissionService;

    public ExecutionController(ExecutionService executionService, SubmissionService submissionService) {
        this.executionService = executionService;
        this.submissionService = submissionService;
    }

    /**
     * RUN CODE endpoint: executes complete standalone program against custom stdin only.
     * Never evaluates hidden test cases.
     */
    @PostMapping("/execute")
    public ExecuteResponseDto runCode(@Valid @RequestBody ExecuteRequestDto request) {
        return executionService.runCustomInput(request);
    }

    /**
     * SUBMIT CODE endpoint: evaluates complete standalone program against all hidden test cases.
     * Never returns hidden inputs or expected outputs.
     */
    @PostMapping("/submissions")
    public SubmissionResponseDto submitCode(@Valid @RequestBody SubmitRequestDto request) {
        return submissionService.submitSolution(request);
    }

    @GetMapping("/exam-sessions/{sessionId}/questions/{questionId}/submissions")
    public List<SubmissionResponseDto> listSubmissions(
            @PathVariable UUID sessionId,
            @PathVariable Long questionId
    ) {
        return submissionService.listSessionQuestionSubmissions(sessionId, questionId);
    }
}
