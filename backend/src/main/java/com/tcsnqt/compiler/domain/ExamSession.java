package com.tcsnqt.compiler.domain;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "exam_sessions")
public class ExamSession {
    @Id
    private UUID id;

    @Column(name = "candidate_name", nullable = false, length = 120)
    private String candidateName;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(name = "duration_minutes", nullable = false)
    private Integer durationMinutes;

    @Column(name = "started_at", nullable = false)
    private Instant startedAt;

    @Column(name = "ends_at", nullable = false)
    private Instant endsAt;

    @Column(name = "submitted_at")
    private Instant submittedAt;

    @Column(nullable = false, length = 20)
    private String status;

    @Column(name = "total_score", nullable = false)
    private Integer totalScore;

    @Column(name = "max_score", nullable = false)
    private Integer maxScore;

    public ExamSession() {}

    public ExamSession(UUID id, String candidateName, String title, int durationMinutes, Instant startedAt, Instant endsAt, int maxScore) {
        this.id = id;
        this.candidateName = candidateName;
        this.title = title;
        this.durationMinutes = durationMinutes;
        this.startedAt = startedAt;
        this.endsAt = endsAt;
        this.status = "ACTIVE";
        this.totalScore = 0;
        this.maxScore = maxScore;
    }

    public UUID getId() { return id; }
    public String getCandidateName() { return candidateName; }
    public String getTitle() { return title; }
    public Integer getDurationMinutes() { return durationMinutes; }
    public Instant getStartedAt() { return startedAt; }
    public Instant getEndsAt() { return endsAt; }
    public Instant getSubmittedAt() { return submittedAt; }
    public void setSubmittedAt(Instant submittedAt) { this.submittedAt = submittedAt; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Integer getTotalScore() { return totalScore; }
    public void setTotalScore(Integer totalScore) { this.totalScore = totalScore; }
    public Integer getMaxScore() { return maxScore; }
    public void setMaxScore(Integer maxScore) { this.maxScore = maxScore; }
}
