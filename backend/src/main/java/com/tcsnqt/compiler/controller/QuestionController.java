package com.tcsnqt.compiler.controller;

import com.tcsnqt.compiler.dto.ApiDtos.QuestionDetailDto;
import com.tcsnqt.compiler.dto.ApiDtos.QuestionSummaryDto;
import com.tcsnqt.compiler.service.QuestionService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/questions")
public class QuestionController {
    private final QuestionService questionService;

    public QuestionController(QuestionService questionService) {
        this.questionService = questionService;
    }

    @GetMapping
    public List<QuestionSummaryDto> list() {
        return questionService.listAllSummaries();
    }

    @GetMapping("/{id}")
    public QuestionDetailDto get(@PathVariable Long id) {
        return questionService.getDetail(id);
    }
}
