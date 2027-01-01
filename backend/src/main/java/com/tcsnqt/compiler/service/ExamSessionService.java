package com.tcsnqt.compiler.service;

import com.tcsnqt.compiler.domain.ExamSession;
import com.tcsnqt.compiler.domain.Question;
import com.tcsnqt.compiler.domain.Submission;
import com.tcsnqt.compiler.domain.UserDraft;
import com.tcsnqt.compiler.dto.ApiDtos.CreateExamSessionRequestDto;
import com.tcsnqt.compiler.dto.ApiDtos.ExamSessionDto;
import com.tcsnqt.compiler.dto.ApiDtos.QuestionExamStatusDto;
import com.tcsnqt.compiler.exception.ResourceNotFoundException;
import com.tcsnqt.compiler.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.Instant;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class ExamSessionService {
    private final ExamSessionRepository examSessionRepository;
    private final QuestionRepository questionRepository;
    private final HiddenTestCaseRepository hiddenTestCaseRepository;
    private final SubmissionRepository submissionRepository;
    private final UserDraftRepository userDraftRepository;

    public ExamSessionService(
            ExamSessionRepository examSessionRepository,
            QuestionRepository questionRepository,
            HiddenTestCaseRepository hiddenTestCaseRepository,
            SubmissionRepository submissionRepository,
            UserDraftRepository userDraftRepository
    ) {
        this.examSessionRepository = examSessionRepository;
        this.questionRepository = questionRepository;
        this.hiddenTestCaseRepository = hiddenTestCaseRepository;
        this.submissionRepository = submissionRepository;
        this.userDraftRepository = userDraftRepository;
    }

    @Transactional
    public ExamSessionDto createSession(CreateExamSessionRequestDto req) {
        List<Question> questions = questionRepository.findAllByOrderByQuestionNumberAsc();
        int maxScore = questions.stream().mapToInt(Question::getMarks).sum();
        int duration = (req != null && req.durationMinutes() != null) ? req.durationMinutes() : 90;
        String candidate = (req != null && req.candidateName() != null && !req.candidateName().isBlank())
                ? req.candidateName().trim()
                : "Candidate";
        String title = (req != null && req.title() != null && !req.title().isBlank())
                ? req.title().trim()
                : "TCS NQT Coding Assessment";

        Instant now = Instant.now();
        ExamSession session = new ExamSession(
                UUID.randomUUID(),
                candidate,
                title,
                duration,
                now,
                now.plus(Duration.ofMinutes(duration)),
                maxScore
        );
        examSessionRepository.save(session);
        return buildDto(session);
    }

    @Transactional
    public ExamSessionDto getSession(UUID id) {
        ExamSession session = examSessionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Exam session not found: " + id));
        if ("ACTIVE".equals(session.getStatus()) && Instant.now().isAfter(session.getEndsAt())) {
            session.setStatus("EXPIRED");
            examSessionRepository.save(session);
        }
        return buildDto(session);
    }

    @Transactional
    public ExamSessionDto finishSession(UUID id) {
        ExamSession session = examSessionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Exam session not found: " + id));
        if ("ACTIVE".equals(session.getStatus())) {
            session.setStatus("SUBMITTED");
            session.setSubmittedAt(Instant.now());
            examSessionRepository.save(session);
        }
        return buildDto(session);
    }

    private ExamSessionDto buildDto(ExamSession session) {
        List<Question> questions = questionRepository.findAllByOrderByQuestionNumberAsc();
        Map<Long, Long> caseCounts = new HashMap<>();
        for (Object[] row : hiddenTestCaseRepository.countGroupedByQuestionId()) {
            caseCounts.put(((Number) row[0]).longValue(), ((Number) row[1]).longValue());
        }
        List<Submission> submissions = submissionRepository.findBySessionIdOrderByCreatedAtDesc(session.getId());
        Map<Long, List<Submission>> byQuestion = submissions.stream()
                .collect(Collectors.groupingBy(s -> s.getQuestion().getId()));
        Set<Long> draftedQuestionIds = userDraftRepository.findBySessionId(session.getId()).stream()
                .filter(d -> d.getSourceCode() != null && !d.getSourceCode().isEmpty())
                .map(UserDraft::getQuestionId)
                .collect(Collectors.toSet());

        List<QuestionExamStatusDto> statuses = new ArrayList<>();
        int totalEarned = 0;

        for (Question q : questions) {
            List<Submission> qSubs = byQuestion.getOrDefault(q.getId(), List.of());
            int totalCases = caseCounts.getOrDefault(q.getId(), 0L).intValue();
            int bestPassed = 0;
            String bestVerdict = draftedQuestionIds.contains(q.getId()) ? "Attempted" : "Unvisited";
            int earned = 0;

            for (Submission s : qSubs) {
                if ("Accepted".equals(s.getVerdict())) {
                    bestPassed = s.getPassedCount();
                    bestVerdict = "Accepted";
                    break;
                }
                if (s.getPassedCount() > bestPassed) {
                    bestPassed = s.getPassedCount();
                    bestVerdict = s.getVerdict();
                }
            }
            if (!qSubs.isEmpty() && ("Unvisited".equals(bestVerdict) || "Attempted".equals(bestVerdict))) {
                bestVerdict = qSubs.get(0).getVerdict();
            }
            if (totalCases > 0 && bestPassed > 0) {
                earned = (int) Math.round((q.getMarks() * (double) bestPassed) / totalCases);
            }
            totalEarned += earned;
            statuses.add(new QuestionExamStatusDto(
                    q.getId(),
                    q.getQuestionNumber(),
                    q.getTitle(),
                    q.getMarks(),
                    bestVerdict,
                    bestPassed,
                    totalCases,
                    earned,
                    qSubs.size(),
                    draftedQuestionIds.contains(q.getId())
            ));
        }

        long remaining = "ACTIVE".equals(session.getStatus())
                ? Math.max(0, Duration.between(Instant.now(), session.getEndsAt()).getSeconds())
                : 0;

        return new ExamSessionDto(
                session.getId(),
                session.getCandidateName(),
                session.getTitle(),
                session.getDurationMinutes(),
                session.getStartedAt(),
                session.getEndsAt(),
                session.getSubmittedAt(),
                session.getStatus(),
                totalEarned,
                session.getMaxScore(),
                remaining,
                statuses
        );
    }
}
