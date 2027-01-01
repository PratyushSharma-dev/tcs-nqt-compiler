package com.tcsnqt.compiler.repository;

import com.tcsnqt.compiler.domain.UserDraft;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface UserDraftRepository extends JpaRepository<UserDraft, Long> {
    List<UserDraft> findBySessionId(UUID sessionId);
    Optional<UserDraft> findBySessionIdAndQuestionIdAndLanguageKey(UUID sessionId, Long questionId, String languageKey);
}
