package com.tcsnqt.compiler.repository;

import com.tcsnqt.compiler.domain.Question;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface QuestionRepository extends JpaRepository<Question, Long> {
    List<Question> findAllByOrderByQuestionNumberAsc();
    Optional<Question> findBySlug(String slug);
}
