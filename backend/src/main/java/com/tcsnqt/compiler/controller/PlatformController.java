package com.tcsnqt.compiler.controller;

import com.tcsnqt.compiler.config.ExecutionProperties;
import com.tcsnqt.compiler.dto.ApiDtos.LanguageDto;
import com.tcsnqt.compiler.service.ExecutionService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class PlatformController {
    private final ExecutionService executionService;
    private final ExecutionProperties executionProperties;

    public PlatformController(ExecutionService executionService, ExecutionProperties executionProperties) {
        this.executionService = executionService;
        this.executionProperties = executionProperties;
    }

    @GetMapping("/languages")
    public List<LanguageDto> languages() {
        return executionService.supportedLanguages();
    }

    @GetMapping("/engine/health")
    public Map<String, Object> engineHealth() {
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("mode", executionProperties.getMode());
        out.put("engine", executionService.engineHealth());
        return out;
    }
}
