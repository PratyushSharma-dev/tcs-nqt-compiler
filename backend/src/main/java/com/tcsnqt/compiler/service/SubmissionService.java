package com.tcsnqt.compiler.service;

import com.tcsnqt.compiler.config.ExecutionProperties;
import com.tcsnqt.compiler.domain.*;
import com.tcsnqt.compiler.dto.ApiDtos.CaseResultDto;
import com.tcsnqt.compiler.dto.ApiDtos.SubmissionResponseDto;
import com.tcsnqt.compiler.dto.ApiDtos.SubmitRequestDto;
import com.tcsnqt.compiler.execution.CodeExecutionEngine;
import com.tcsnqt.compiler.execution.CodeExecutionEngine.BatchCaseOutcome;
import com.tcsnqt.compiler.execution.CodeExecutionEngine.BatchExecutionRequest;
import com.tcsnqt.compiler.execution.CodeExecutionEngine.BatchExecutionResult;
import com.tcsnqt.compiler.execution.CodeExecutionEngine.TestCasePayload;
import com.tcsnqt.compiler.execution.ExecutionRouter;
import com.tcsnqt.compiler.repository.ExamSessionRepository;
import com.tcsnqt.compiler.repository.HiddenTestCaseRepository;
import com.tcsnqt.compiler.repository.SubmissionRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

@Service
public class SubmissionService {
    private final QuestionService questionService;
    private final ExecutionService executionService;
    private final HiddenTestCaseRepository hiddenTestCaseRepository;
    private final SubmissionRepository submissionRepository;
    private final ExamSessionRepository examSessionRepository;
    private final ExecutionRouter executionRouter;
    private final TransactionTemplate transactionTemplate;

    public SubmissionService(
            QuestionService questionService,
            ExecutionService executionService,
            HiddenTestCaseRepository hiddenTestCaseRepository,
            SubmissionRepository submissionRepository,
            ExamSessionRepository examSessionRepository,
            ExecutionRouter executionRouter,
            TransactionTemplate transactionTemplate
    ) {
        this.questionService = questionService;
        this.executionService = executionService;
        this.hiddenTestCaseRepository = hiddenTestCaseRepository;
        this.submissionRepository = submissionRepository;
        this.examSessionRepository = examSessionRepository;
        this.executionRouter = executionRouter;
        this.transactionTemplate = transactionTemplate;
    }

    public SubmissionResponseDto submitSolution(SubmitRequestDto request) {
        if (request.sourceCode().isBlank()) {
            throw new IllegalArgumentException("Code editor is empty. Write your complete standalone program before submitting.");
        }

        if (request.sessionId() != null) {
            ExamSession session = examSessionRepository.findById(request.sessionId()).orElse(null);
            if (session != null && !"ACTIVE".equals(session.getStatus())) {
                throw new IllegalArgumentException("This examination session has already ended (" + session.getStatus() + ").");
            }
            if (session != null && Instant.now().isAfter(session.getEndsAt())) {
                session.setStatus("EXPIRED");
                examSessionRepository.save(session);
                throw new IllegalArgumentException("Examination time has expired.");
            }
        }

        Question question = questionService.getQuestionOrThrow(request.questionId());
        ExecutionProperties.LanguageProps lang = executionService.resolveLanguage(request.language());
        List<HiddenTestCase> hiddenCases = hiddenTestCaseRepository.findByQuestionIdOrderByCaseNumberAsc(question.getId());
        if (hiddenCases.isEmpty()) {
            throw new IllegalStateException("No hidden test cases configured for this question.");
        }

        // Hidden test case inputs/expected outputs stay strictly on the server -> execution engine!
        List<TestCasePayload> payloads = hiddenCases.stream()
                .map(tc -> new TestCasePayload(tc.getCaseNumber(), tc.getStdinData(), tc.getExpectedOutput()))
                .toList();

        double cpuLimitSec = Math.max(0.5, question.getTimeLimitMs() / 1000.0);
        double wallLimitSec = Math.max(cpuLimitSec + 2.5, 5.0);

        CodeExecutionEngine engine = executionRouter.activeEngine();
        BatchExecutionResult eval = engine.evaluateBatch(new BatchExecutionRequest(
                request.language(),
                lang.getId(),
                request.sourceCode(),
                payloads,
                cpuLimitSec,
                wallLimitSec,
                question.getMemoryLimitKb(),
                question.getComparisonMode()
        ));

        return transactionTemplate.execute(status -> {
            Submission persisted = persistSubmission(request, question, lang.getId(), eval);
            return toDto(persisted, question);
        });
    }

    private Submission persistSubmission(
            SubmitRequestDto request,
            Question question,
            int languageId,
            BatchExecutionResult eval
    ) {
        Submission submission = new Submission();
        submission.setId(UUID.randomUUID());
        submission.setSessionId(request.sessionId());
        submission.setQuestion(question);
        submission.setLanguageKey(request.language());
        submission.setLanguageId(languageId);
        submission.setSourceCode(request.sourceCode());
        submission.setVerdict(eval.verdict());
        submission.setPassedCount(eval.passedCount());
        submission.setTotalCount(eval.totalCount());
        submission.setCompileOutput(eval.compileOutput());
        submission.setStderr(eval.stderr());
        submission.setCompileTimeMs(eval.compileTimeMs());
        submission.setMaxTimeMs(eval.maxTimeMs());
        submission.setTotalTimeMs(eval.totalTimeMs());
        submission.setMaxMemoryKb(eval.maxMemoryKb());
        submission.setIsolationMode(eval.isolationMode());
        submission.setEngineMode(eval.engineMode());
        submission.setReusedCompilation(eval.reusedCompilation());
        submission.setCreatedAt(Instant.now());

        for (BatchCaseOutcome outcome : eval.results()) {
            submission.getCaseResults().add(new SubmissionCaseResult(
                    submission,
                    outcome.caseNumber(),
                    outcome.verdict(),
                    outcome.timeMs(),
                    outcome.memoryKb(),
                    outcome.exitCode()
            ));
        }

        Submission saved = submissionRepository.save(submission);
        if (request.sessionId() != null) {
            recomputeSessionScore(request.sessionId());
        }
        return saved;
    }

    @Transactional
    public void recomputeSessionScore(UUID sessionId) {
        ExamSession session = examSessionRepository.findById(sessionId).orElse(null);
        if (session == null) return;
        List<Submission> subs = submissionRepository.findBySessionIdOrderByCreatedAtDesc(sessionId);
        int earned = subs.stream()
                .collect(java.util.stream.Collectors.groupingBy(s -> s.getQuestion().getId()))
                .values().stream()
                .mapToInt(list -> list.stream().mapToInt(s -> {
                    if (s.getTotalCount() == 0) return 0;
                    int marks = s.getQuestion().getMarks();
                    return (int) Math.round((marks * (double) s.getPassedCount()) / s.getTotalCount());
                }).max().orElse(0))
                .sum();
        session.setTotalScore(earned);
        examSessionRepository.save(session);
    }

    @Transactional(readOnly = true)
    public List<SubmissionResponseDto> listSessionQuestionSubmissions(UUID sessionId, Long questionId) {
        Question question = questionService.getQuestionOrThrow(questionId);
        return submissionRepository.findTop20BySessionIdAndQuestionIdOrderByCreatedAtDesc(sessionId, questionId)
                .stream()
                .map(s -> toDto(s, question))
                .toList();
    }

    private SubmissionResponseDto toDto(Submission s, Question q) {
        List<CaseResultDto> cases = s.getCaseResults().stream()
                .map(c -> new CaseResultDto(c.getCaseNumber(), c.getVerdict(), c.getTimeMs(), c.getMemoryKb(), c.getExitCode()))
                .toList();
        return new SubmissionResponseDto(
                s.getId(),
                q.getId(),
                s.getLanguageKey(),
                s.getLanguageId(),
                s.getVerdict(),
                s.getPassedCount(),
                s.getTotalCount(),
                s.getCompileOutput() == null ? "" : s.getCompileOutput(),
                s.getStderr() == null ? "" : s.getStderr(),
                s.getCompileTimeMs(),
                s.getMaxTimeMs(),
                s.getTotalTimeMs(),
                s.getMaxMemoryKb(),
                q.getTimeLimitMs(),
                q.getMemoryLimitKb(),
                s.getEngineMode(),
                s.getIsolationMode(),
                s.isReusedCompilation(),
                cases,
                s.getCreatedAt()
        );
    }
}
