package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.EquipmentPackageDto;
import ro.university.sportshop.dto.GeneratePackageRequest;
import ro.university.sportshop.jdbc.PackageJdbcRepository;

@Service
public class PackageService {
    private final QuestionnaireService questionnaireService;
    private final UserService userService;
    private final PackageJdbcRepository packageRepository;

    public PackageService(QuestionnaireService questionnaireService, UserService userService, PackageJdbcRepository packageRepository) {
        this.questionnaireService = questionnaireService;
        this.userService = userService;
        this.packageRepository = packageRepository;
    }

    public EquipmentPackageDto generate(Integer userId, GeneratePackageRequest request) {
        questionnaireService.requireOwner(request.questionnaireId(), userId);
        Integer packageId = packageRepository.callGenerateEquipmentPackage(userId, request.questionnaireId(), request.sportId());
        return getPackage(packageId);
    }

    public EquipmentPackageDto getPackage(Integer packageId) {
        return packageRepository.findPackageById(packageId)
                .orElseThrow(() -> new IllegalArgumentException("Pachetul nu exista"));
    }

    public EquipmentPackageDto getPackageForUser(Integer userId, Integer packageId) {
        userService.requireUser(userId);
        EquipmentPackageDto dto = getPackage(packageId);
        if (!dto.userId().equals(userId)) {
            throw new IllegalArgumentException("Pachetul nu apartine utilizatorului");
        }
        return dto;
    }
}
