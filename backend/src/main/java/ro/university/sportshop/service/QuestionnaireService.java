package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.QuestionDto;
import ro.university.sportshop.dto.QuestionnaireCreateRequest;
import ro.university.sportshop.dto.QuestionnaireDto;
import ro.university.sportshop.jdbc.QuestionnaireJdbcRepository;

import java.math.BigDecimal;
import java.util.List;

@Service
public class QuestionnaireService {
    private final UserService userService;
    private final QuestionnaireJdbcRepository questionnaireRepository;

    public QuestionnaireService(UserService userService, QuestionnaireJdbcRepository questionnaireRepository) {
        this.userService = userService;
        this.questionnaireRepository = questionnaireRepository;
    }

    public List<QuestionDto> getQuestions() {
        return questionnaireRepository.findActiveQuestionsWithOptions();
    }

    public QuestionnaireDto create(Integer userId, QuestionnaireCreateRequest request) {
        userService.requireUser(userId);
        BigDecimal budget = request.estimatedBudget() == null ? BigDecimal.ZERO : request.estimatedBudget();
        QuestionnaireCreateRequest normalized = new QuestionnaireCreateRequest(budget, request.answers());
        return questionnaireRepository.createQuestionnaire(userId, normalized);
    }

    public List<QuestionnaireDto> history(Integer userId) {
        userService.requireUser(userId);
        return questionnaireRepository.findHistoryByUserId(userId);
    }

    public void requireOwner(Integer questionnaireId, Integer userId) {
        userService.requireUser(userId);
        if (!questionnaireRepository.isOwner(questionnaireId, userId)) {
            throw new IllegalArgumentException("Chestionarul nu apartine utilizatorului");
        }
    }
}
