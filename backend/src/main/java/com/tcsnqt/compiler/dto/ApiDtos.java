package com.tcsnqt.compiler.dto;

import jakarta.validation.constraints.*;
import java.time.Instant;
import java.util.List;
import java.util.UUID;

public final class ApiDtos {
    private ApiDtos() {}

    public record LanguageDto(
            String key,
            int id,
            String name,
            String monaco,
            String extension
    ) {}

    public record QuestionSummaryDto(
            Long id,
            int questionNumber,
            String slug,
            String title,
            String difficulty,
            int marks,
            String topic,
            int timeLimitMs,
            int memoryLimitKb,
            long hiddenTestCaseCount
    ) {}

    public record QuestionDetailDto(
            Long id,
            int questionNumber,
            String slug,
            String title,
            String difficulty,
            int marks,
            String topic,
            String problemStatement,
            String inputFormat,
            String outputFormat,
            String constraintsText,
            String sampleInput,
            String sampleOutput,
            String sampleExplanation,
            int timeLimitMs,
            int memoryLimitKb,
            String comparisonMode,
            long hiddenTestCaseCount
    ) {}

    public record ExecuteRequestDto(
            @NotNull Long questionId,
            UUID sessionId,
            @NotBlank @Pattern(regexp = "java|python|cpp", message = "Language must be one of: java, python, cpp") String language,
            @NotNull @Size(max = 65536, message = "Source code exceeds 64 KB limit.") String sourceCode,
            @Size(max = 524288, message = "Custom input exceeds 512 KB limit.") String customInput
    ) {}

    public record ExecuteResponseDto(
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
            String language,
            int languageId,
            int timeLimitMs,
            int memoryLimitKb,
            String engineMode,
            String isolationMode,
            boolean truncated,
            Instant executedAt
    ) {}

    public record SubmitRequestDto(
            @NotNull Long questionId,
            UUID sessionId,
            @NotBlank @Pattern(regexp = "java|python|cpp", message = "Language must be one of: java, python, cpp") String language,
            @NotNull @Size(max = 65536, message = "Source code exceeds 64 KB limit.") String sourceCode
    ) {}

    /**
     * Never contains hidden test-case stdin or expected output.
     */
    public record CaseResultDto(
            int caseNumber,
            String verdict,
            double timeMs,
            int memoryKb,
            Integer exitCode
    ) {}

    public record SubmissionResponseDto(
            UUID submissionId,
            Long questionId,
            String language,
            int languageId,
            String verdict,
            int passedCount,
            int totalCount,
            String compileOutput,
            String stderr,
            double compileTimeMs,
            double maxTimeMs,
            double totalTimeMs,
            int maxMemoryKb,
            int timeLimitMs,
            int memoryLimitKb,
            String engineMode,
            String isolationMode,
            boolean reusedCompilation,
            List<CaseResultDto> caseResults,
            Instant createdAt
    ) {}

    public record CreateExamSessionRequestDto(
            @Size(max = 120) String candidateName,
            @Size(max = 200) String title,
            @Min(10) @Max(240) Integer durationMinutes
    ) {}

    public record QuestionExamStatusDto(
            Long questionId,
            int questionNumber,
            String title,
            int marks,
            String bestVerdict,
            int bestPassedCount,
            int totalCount,
            int earnedMarks,
            int attemptCount,
            boolean hasDraft
    ) {}

    public record ExamSessionDto(
            UUID id,
            String candidateName,
            String title,
            int durationMinutes,
            Instant startedAt,
            Instant endsAt,
            Instant submittedAt,
            String status,
            int totalScore,
            int maxScore,
            long remainingSeconds,
            List<QuestionExamStatusDto> questionStatuses
    ) {}

    public record DraftDto(
            Long questionId,
            String language,
            String sourceCode,
            Instant updatedAt
    ) {}

    public record SaveDraftRequestDto(
            @NotNull Long questionId,
            @NotBlank @Pattern(regexp = "java|python|cpp", message = "Language must be one of: java, python, cpp") String language,
            @NotNull @Size(max = 65536, message = "Source code exceeds 64 KB limit.") String sourceCode
    ) {}
}
