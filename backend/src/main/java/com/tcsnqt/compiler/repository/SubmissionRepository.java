package com.tcsnqt.compiler.repository;

import com.tcsnqt.compiler.domain.Submission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.UUID;

public interface SubmissionRepository extends JpaRepository<Submission, UUID> {
    @Query("SELECT s FROM Submission s JOIN FETCH s.question WHERE s.sessionId = :sessionId ORDER BY s.createdAt DESC")
    List<Submission> findBySessionIdOrderByCreatedAtDesc(@Param("sessionId") UUID sessionId);

    @Query("SELECT DISTINCT s FROM Submission s JOIN FETCH s.question LEFT JOIN FETCH s.caseResults WHERE s.sessionId = :sessionId AND s.question.id = :questionId ORDER BY s.createdAt DESC")
    List<Submission> findTop20BySessionIdAndQuestionIdOrderByCreatedAtDesc(@Param("sessionId") UUID sessionId, @Param("questionId") Long questionId);
}
