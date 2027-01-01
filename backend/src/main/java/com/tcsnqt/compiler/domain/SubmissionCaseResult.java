package com.tcsnqt.compiler.domain;

import jakarta.persistence.*;

@Entity
@Table(name = "submission_case_results")
public class SubmissionCaseResult {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "submission_id", nullable = false)
    private Submission submission;

    @Column(name = "case_number", nullable = false)
    private Integer caseNumber;

    @Column(nullable = false, length = 40)
    private String verdict;

    @Column(name = "time_ms", nullable = false)
    private Double timeMs;

    @Column(name = "memory_kb", nullable = false)
    private Integer memoryKb;

    @Column(name = "exit_code")
    private Integer exitCode;

    public SubmissionCaseResult() {}

    public SubmissionCaseResult(Submission submission, int caseNumber, String verdict, double timeMs, int memoryKb, Integer exitCode) {
        this.submission = submission;
        this.caseNumber = caseNumber;
        this.verdict = verdict;
        this.timeMs = timeMs;
        this.memoryKb = memoryKb;
        this.exitCode = exitCode;
    }

    public Long getId() { return id; }
    public Submission getSubmission() { return submission; }
    public Integer getCaseNumber() { return caseNumber; }
    public String getVerdict() { return verdict; }
    public Double getTimeMs() { return timeMs; }
    public Integer getMemoryKb() { return memoryKb; }
    public Integer getExitCode() { return exitCode; }
}
