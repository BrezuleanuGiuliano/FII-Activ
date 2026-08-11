package ro.university.sportshop.controller;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import ro.university.sportshop.dto.QuestionDto;
import ro.university.sportshop.dto.QuestionnaireCreateRequest;
import ro.university.sportshop.dto.QuestionnaireDto;
import ro.university.sportshop.service.QuestionnaireService;

import java.util.List;

@RestController
@RequestMapping("/api/questionnaire")
public class QuestionnaireController {
    private final QuestionnaireService questionnaireService;

    public QuestionnaireController(QuestionnaireService questionnaireService) {
        this.questionnaireService = questionnaireService;
    }

    @GetMapping("/questions")
    public List<QuestionDto> questions() {
        return questionnaireService.getQuestions();
    }

    @PostMapping
    public QuestionnaireDto create(@RequestParam Integer userId, @Valid @RequestBody QuestionnaireCreateRequest request) {
        return questionnaireService.create(userId, request);
    }

    @GetMapping("/history")
    public List<QuestionnaireDto> history(@RequestParam Integer userId) {
        return questionnaireService.history(userId);
    }
}
