package com.tcsnqt.compiler.domain;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Entity
@Table(name = "submissions")
public class Submission {
    @Id
    private UUID id;

    @Column(name = "session_id")
    private UUID sessionId;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;

    @Column(name = "language_key", nullable = false, length = 20)
    private String languageKey;

    @Column(name = "language_id", nullable = false)
    private Integer languageId;

    @Column(name = "source_code", nullable = false, columnDefinition = "TEXT")
    private String sourceCode;

    @Column(nullable = false, length = 40)
    private String verdict;

    @Column(name = "passed_count", nullable = false)
    private Integer passedCount;

    @Column(name = "total_count", nullable = false)
    private Integer totalCount;

    @Column(name = "compile_output", columnDefinition = "TEXT")
    private String compileOutput;

    @Column(columnDefinition = "TEXT")
    private String stderr;

    @Column(name = "compile_time_ms", nullable = false)
    private Double compileTimeMs = 0.0;

    @Column(name = "max_time_ms", nullable = false)
    private Double maxTimeMs = 0.0;

    @Column(name = "total_time_ms", nullable = false)
    private Double totalTimeMs = 0.0;

    @Column(name = "max_memory_kb", nullable = false)
    private Integer maxMemoryKb = 0;

    @Column(name = "isolation_mode", length = 80)
    private String isolationMode;

    @Column(name = "engine_mode", length = 40)
    private String engineMode;

    @Column(name = "reused_compilation", nullable = false)
    private boolean reusedCompilation;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @OneToMany(mappedBy = "submission", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("caseNumber ASC")
    private List<SubmissionCaseResult> caseResults = new ArrayList<>();

    public Submission() {}

    public UUID getId() { return id; }
    public void setId(UUID id) { this.id = id; }
    public UUID getSessionId() { return sessionId; }
    public void setSessionId(UUID sessionId) { this.sessionId = sessionId; }
    public Question getQuestion() { return question; }
    public void setQuestion(Question question) { this.question = question; }
    public String getLanguageKey() { return languageKey; }
    public void setLanguageKey(String languageKey) { this.languageKey = languageKey; }
    public Integer getLanguageId() { return languageId; }
    public void setLanguageId(Integer languageId) { this.languageId = languageId; }
    public String getSourceCode() { return sourceCode; }
    public void setSourceCode(String sourceCode) { this.sourceCode = sourceCode; }
    public String getVerdict() { return verdict; }
    public void setVerdict(String verdict) { this.verdict = verdict; }
    public Integer getPassedCount() { return passedCount; }
    public void setPassedCount(Integer passedCount) { this.passedCount = passedCount; }
    public Integer getTotalCount() { return totalCount; }
    public void setTotalCount(Integer totalCount) { this.totalCount = totalCount; }
    public String getCompileOutput() { return compileOutput; }
    public void setCompileOutput(String compileOutput) { this.compileOutput = compileOutput; }
    public String getStderr() { return stderr; }
    public void setStderr(String stderr) { this.stderr = stderr; }
    public Double getCompileTimeMs() { return compileTimeMs; }
    public void setCompileTimeMs(Double compileTimeMs) { this.compileTimeMs = compileTimeMs; }
    public Double getMaxTimeMs() { return maxTimeMs; }
    public void setMaxTimeMs(Double maxTimeMs) { this.maxTimeMs = maxTimeMs; }
    public Double getTotalTimeMs() { return totalTimeMs; }
    public void setTotalTimeMs(Double totalTimeMs) { this.totalTimeMs = totalTimeMs; }
    public Integer getMaxMemoryKb() { return maxMemoryKb; }
    public void setMaxMemoryKb(Integer maxMemoryKb) { this.maxMemoryKb = maxMemoryKb; }
    public String getIsolationMode() { return isolationMode; }
    public void setIsolationMode(String isolationMode) { this.isolationMode = isolationMode; }
    public String getEngineMode() { return engineMode; }
    public void setEngineMode(String engineMode) { this.engineMode = engineMode; }
    public boolean isReusedCompilation() { return reusedCompilation; }
    public void setReusedCompilation(boolean reusedCompilation) { this.reusedCompilation = reusedCompilation; }
    public Instant getCreatedAt() { return createdAt; }
    public void setCreatedAt(Instant createdAt) { this.createdAt = createdAt; }
    public List<SubmissionCaseResult> getCaseResults() { return caseResults; }
}
