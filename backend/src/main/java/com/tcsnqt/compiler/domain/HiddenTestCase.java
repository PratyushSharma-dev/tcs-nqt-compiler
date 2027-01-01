package com.tcsnqt.compiler.domain;

import jakarta.persistence.*;

/**
 * Hidden test cases used exclusively on the backend during code submission.
 * Never map `stdinData` or `expectedOutput` to any API response DTO.
 */
@Entity
@Table(name = "hidden_test_cases")
public class HiddenTestCase {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;

    @Column(name = "case_number", nullable = false)
    private Integer caseNumber;

    @Column(name = "stdin_data", nullable = false, columnDefinition = "TEXT")
    private String stdinData;

    @Column(name = "expected_output", nullable = false, columnDefinition = "TEXT")
    private String expectedOutput;

    @Column(name = "is_hidden", nullable = false)
    private boolean hidden = true;

    public Long getId() { return id; }
    public Question getQuestion() { return question; }
    public Integer getCaseNumber() { return caseNumber; }
    public String getStdinData() { return stdinData; }
    public String getExpectedOutput() { return expectedOutput; }
    public boolean isHidden() { return hidden; }
}
