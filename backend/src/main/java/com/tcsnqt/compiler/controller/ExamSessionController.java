package com.tcsnqt.compiler.controller;

import com.tcsnqt.compiler.dto.ApiDtos.*;
import com.tcsnqt.compiler.service.DraftService;
import com.tcsnqt.compiler.service.ExamSessionService;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/exam-sessions")
public class ExamSessionController {
    private final ExamSessionService examSessionService;
    private final DraftService draftService;

    public ExamSessionController(ExamSessionService examSessionService, DraftService draftService) {
        this.examSessionService = examSessionService;
        this.draftService = draftService;
    }

    @PostMapping
    public ExamSessionDto create(@RequestBody(required = false) @Valid CreateExamSessionRequestDto request) {
        return examSessionService.createSession(request);
    }

    @GetMapping("/{id}")
    public ExamSessionDto get(@PathVariable UUID id) {
        return examSessionService.getSession(id);
    }

    @PostMapping("/{id}/finish")
    public ExamSessionDto finish(@PathVariable UUID id) {
        return examSessionService.finishSession(id);
    }

    @GetMapping("/{id}/drafts")
    public List<DraftDto> listDrafts(@PathVariable UUID id) {
        return draftService.listDrafts(id);
    }

    @PutMapping("/{id}/drafts")
    public DraftDto saveDraft(@PathVariable UUID id, @Valid @RequestBody SaveDraftRequestDto request) {
        return draftService.saveDraft(id, request);
    }
}
