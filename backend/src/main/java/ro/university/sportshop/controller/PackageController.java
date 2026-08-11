package ro.university.sportshop.controller;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import ro.university.sportshop.dto.EquipmentPackageDto;
import ro.university.sportshop.dto.GeneratePackageRequest;
import ro.university.sportshop.service.PackageService;

@RestController
@RequestMapping("/api/packages")
public class PackageController {
    private final PackageService packageService;

    public PackageController(PackageService packageService) {
        this.packageService = packageService;
    }

    @PostMapping("/generate")
    public EquipmentPackageDto generate(@RequestParam Integer userId, @Valid @RequestBody GeneratePackageRequest request) {
        return packageService.generate(userId, request);
    }

    @GetMapping("/{packageId}")
    public EquipmentPackageDto getPackage(@RequestParam Integer userId, @PathVariable Integer packageId) {
        return packageService.getPackageForUser(userId, packageId);
    }
}
