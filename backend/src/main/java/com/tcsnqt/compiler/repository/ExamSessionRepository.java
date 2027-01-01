package com.tcsnqt.compiler.repository;

import com.tcsnqt.compiler.domain.ExamSession;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface ExamSessionRepository extends JpaRepository<ExamSession, UUID> {
}
