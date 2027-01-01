package com.tcsnqt.compiler.service;

import com.tcsnqt.compiler.domain.Question;
import com.tcsnqt.compiler.dto.ApiDtos.QuestionDetailDto;
import com.tcsnqt.compiler.dto.ApiDtos.QuestionSummaryDto;
import com.tcsnqt.compiler.exception.ResourceNotFoundException;
import com.tcsnqt.compiler.repository.HiddenTestCaseRepository;
import com.tcsnqt.compiler.repository.QuestionRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class QuestionService {
    private final QuestionRepository questionRepository;
    private final HiddenTestCaseRepository hiddenTestCaseRepository;

    public QuestionService(QuestionRepository questionRepository, HiddenTestCaseRepository hiddenTestCaseRepository) {
        this.questionRepository = questionRepository;
        this.hiddenTestCaseRepository = hiddenTestCaseRepository;
    }

    @Transactional(readOnly = true)
    public List<QuestionSummaryDto> listAllSummaries() {
        Map<Long, Long> counts = new HashMap<>();
        for (Object[] row : hiddenTestCaseRepository.countGroupedByQuestionId()) {
            counts.put(((Number) row[0]).longValue(), ((Number) row[1]).longValue());
        }
        return questionRepository.findAllByOrderByQuestionNumberAsc().stream()
                .map(q -> new QuestionSummaryDto(
                        q.getId(),
                        q.getQuestionNumber(),
                        q.getSlug(),
                        q.getTitle(),
                        q.getDifficulty(),
                        q.getMarks(),
                        q.getTopic(),
                        q.getTimeLimitMs(),
                        q.getMemoryLimitKb(),
                        counts.getOrDefault(q.getId(), 0L)
                ))
                .toList();
    }

    @Transactional(readOnly = true)
    public QuestionDetailDto getDetail(Long id) {
        Question q = getQuestionOrThrow(id);
        return new QuestionDetailDto(
                q.getId(),
                q.getQuestionNumber(),
                q.getSlug(),
                q.getTitle(),
                q.getDifficulty(),
                q.getMarks(),
                q.getTopic(),
                q.getProblemStatement(),
                q.getInputFormat(),
                q.getOutputFormat(),
                q.getConstraintsText(),
                q.getSampleInput(),
                q.getSampleOutput(),
                q.getSampleExplanation(),
                q.getTimeLimitMs(),
                q.getMemoryLimitKb(),
                q.getComparisonMode(),
                hiddenTestCaseRepository.countByQuestionId(q.getId())
        );
    }

    @Transactional(readOnly = true)
    public Question getQuestionOrThrow(Long id) {
        return questionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Question not found: " + id));
    }
}
