package com.tcsnqt.compiler.domain;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "user_drafts", uniqueConstraints = {
        @UniqueConstraint(name = "uq_session_question_lang", columnNames = {"session_id", "question_id", "language_key"})
})
public class UserDraft {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "session_id", nullable = false)
    private UUID sessionId;

    @Column(name = "question_id", nullable = false)
    private Long questionId;

    @Column(name = "language_key", nullable = false, length = 20)
    private String languageKey;

    @Column(name = "source_code", nullable = false, columnDefinition = "TEXT")
    private String sourceCode = "";

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    public UserDraft() {}

    public UserDraft(UUID sessionId, Long questionId, String languageKey, String sourceCode) {
        this.sessionId = sessionId;
        this.questionId = questionId;
        this.languageKey = languageKey;
        this.sourceCode = sourceCode == null ? "" : sourceCode;
        this.updatedAt = Instant.now();
    }

    public Long getId() { return id; }
    public UUID getSessionId() { return sessionId; }
    public Long getQuestionId() { return questionId; }
    public String getLanguageKey() { return languageKey; }
    public String getSourceCode() { return sourceCode; }
    public void setSourceCode(String sourceCode) { this.sourceCode = sourceCode == null ? "" : sourceCode; }
    public Instant getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Instant updatedAt) { this.updatedAt = updatedAt; }
}
