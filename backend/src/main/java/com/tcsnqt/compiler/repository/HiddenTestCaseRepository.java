package com.tcsnqt.compiler.repository;

import com.tcsnqt.compiler.domain.HiddenTestCase;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface HiddenTestCaseRepository extends JpaRepository<HiddenTestCase, Long> {
    List<HiddenTestCase> findByQuestionIdOrderByCaseNumberAsc(Long questionId);
    long countByQuestionId(Long questionId);

    @Query("SELECT h.question.id, COUNT(h) FROM HiddenTestCase h GROUP BY h.question.id")
    List<Object[]> countGroupedByQuestionId();
}
