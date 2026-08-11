package ro.university.sportshop.controller;

import org.springframework.web.bind.annotation.*;
import ro.university.sportshop.dto.SportRecommendationDto;
import ro.university.sportshop.service.RecommendationService;

import java.util.List;

@RestController
@RequestMapping("/api/recommendations")
public class RecommendationController {
    private final RecommendationService recommendationService;

    public RecommendationController(RecommendationService recommendationService) {
        this.recommendationService = recommendationService;
    }

    @PostMapping("/generate/{questionnaireId}")
    public List<SportRecommendationDto> generate(@RequestParam Integer userId, @PathVariable Integer questionnaireId) {
        return recommendationService.generate(userId, questionnaireId);
    }

    @GetMapping("/{questionnaireId}")
    public List<SportRecommendationDto> find(@RequestParam Integer userId, @PathVariable Integer questionnaireId) {
        return recommendationService.findByQuestionnaire(userId, questionnaireId);
    }
}
