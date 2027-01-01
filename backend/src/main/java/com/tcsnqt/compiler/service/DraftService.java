package com.tcsnqt.compiler.service;

import com.tcsnqt.compiler.domain.UserDraft;
import com.tcsnqt.compiler.dto.ApiDtos.DraftDto;
import com.tcsnqt.compiler.dto.ApiDtos.SaveDraftRequestDto;
import com.tcsnqt.compiler.repository.ExamSessionRepository;
import com.tcsnqt.compiler.repository.UserDraftRepository;
import com.tcsnqt.compiler.exception.ResourceNotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

@Service
public class DraftService {
    private final UserDraftRepository userDraftRepository;
    private final ExamSessionRepository examSessionRepository;

    public DraftService(UserDraftRepository userDraftRepository, ExamSessionRepository examSessionRepository) {
        this.userDraftRepository = userDraftRepository;
        this.examSessionRepository = examSessionRepository;
    }

    @Transactional(readOnly = true)
    public List<DraftDto> listDrafts(UUID sessionId) {
        if (!examSessionRepository.existsById(sessionId)) {
            throw new ResourceNotFoundException("Exam session not found: " + sessionId);
        }
        return userDraftRepository.findBySessionId(sessionId).stream()
                .map(d -> new DraftDto(d.getQuestionId(), d.getLanguageKey(), d.getSourceCode(), d.getUpdatedAt()))
                .toList();
    }

    @Transactional
    public DraftDto saveDraft(UUID sessionId, SaveDraftRequestDto req) {
        if (!examSessionRepository.existsById(sessionId)) {
            throw new ResourceNotFoundException("Exam session not found: " + sessionId);
        }
        UserDraft draft = userDraftRepository
                .findBySessionIdAndQuestionIdAndLanguageKey(sessionId, req.questionId(), req.language())
                .orElseGet(() -> new UserDraft(sessionId, req.questionId(), req.language(), ""));
        draft.setSourceCode(req.sourceCode());
        draft.setUpdatedAt(Instant.now());
        UserDraft saved = userDraftRepository.save(draft);
        return new DraftDto(saved.getQuestionId(), saved.getLanguageKey(), saved.getSourceCode(), saved.getUpdatedAt());
    }
}
