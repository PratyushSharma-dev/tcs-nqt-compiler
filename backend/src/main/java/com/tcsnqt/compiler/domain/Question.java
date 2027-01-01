package com.tcsnqt.compiler.domain;

import jakarta.persistence.*;
import java.time.Instant;

@Entity
@Table(name = "questions")
public class Question {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "question_number", nullable = false, unique = true)
    private Integer questionNumber;

    @Column(nullable = false, unique = true, length = 120)
    private String slug;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(nullable = false, length = 20)
    private String difficulty;

    @Column(nullable = false)
    private Integer marks;

    @Column(nullable = false, length = 100)
    private String topic;

    @Column(name = "problem_statement", nullable = false, columnDefinition = "TEXT")
    private String problemStatement;

    @Column(name = "input_format", nullable = false, columnDefinition = "TEXT")
    private String inputFormat;

    @Column(name = "output_format", nullable = false, columnDefinition = "TEXT")
    private String outputFormat;

    @Column(name = "constraints_text", nullable = false, columnDefinition = "TEXT")
    private String constraintsText;

    @Column(name = "sample_input", nullable = false, columnDefinition = "TEXT")
    private String sampleInput;

    @Column(name = "sample_output", nullable = false, columnDefinition = "TEXT")
    private String sampleOutput;

    @Column(name = "sample_explanation", columnDefinition = "TEXT")
    private String sampleExplanation;

    @Column(name = "time_limit_ms", nullable = false)
    private Integer timeLimitMs;

    @Column(name = "memory_limit_kb", nullable = false)
    private Integer memoryLimitKb;

    @Column(name = "comparison_mode", nullable = false, length = 30)
    private String comparisonMode;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    public Long getId() { return id; }
    public Integer getQuestionNumber() { return questionNumber; }
    public String getSlug() { return slug; }
    public String getTitle() { return title; }
    public String getDifficulty() { return difficulty; }
    public Integer getMarks() { return marks; }
    public String getTopic() { return topic; }
    public String getProblemStatement() { return problemStatement; }
    public String getInputFormat() { return inputFormat; }
    public String getOutputFormat() { return outputFormat; }
    public String getConstraintsText() { return constraintsText; }
    public String getSampleInput() { return sampleInput; }
    public String getSampleOutput() { return sampleOutput; }
    public String getSampleExplanation() { return sampleExplanation; }
    public Integer getTimeLimitMs() { return timeLimitMs; }
    public Integer getMemoryLimitKb() { return memoryLimitKb; }
    public String getComparisonMode() { return comparisonMode; }
    public Instant getCreatedAt() { return createdAt; }
}
