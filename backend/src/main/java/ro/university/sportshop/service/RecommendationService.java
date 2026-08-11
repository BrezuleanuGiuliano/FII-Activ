package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.SportRecommendationDto;
import ro.university.sportshop.jdbc.RecommendationJdbcRepository;

import java.util.List;

@Service
public class RecommendationService {
    private final QuestionnaireService questionnaireService;
    private final RecommendationJdbcRepository recommendationRepository;

    public RecommendationService(QuestionnaireService questionnaireService, RecommendationJdbcRepository recommendationRepository) {
        this.questionnaireService = questionnaireService;
        this.recommendationRepository = recommendationRepository;
    }

    public List<SportRecommendationDto> generate(Integer userId, Integer questionnaireId) {
        questionnaireService.requireOwner(questionnaireId, userId);
        recommendationRepository.callGenerateSportRecommendations(questionnaireId);
        return recommendationRepository.findByQuestionnaireId(questionnaireId);
    }

    public List<SportRecommendationDto> findByQuestionnaire(Integer userId, Integer questionnaireId) {
        questionnaireService.requireOwner(questionnaireId, userId);
        return recommendationRepository.findByQuestionnaireId(questionnaireId);
    }
}
