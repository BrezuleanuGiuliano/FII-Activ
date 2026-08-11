package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.*;
import ro.university.sportshop.jdbc.ProductJdbcRepository;

import java.util.List;

@Service
public class ProductService {
    private final ProductJdbcRepository productRepository;

    public ProductService(ProductJdbcRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<ProductDto> findAll() {
        return productRepository.findAllProducts();
    }

    public List<ProductCategoryDto> findCategories() {
        return productRepository.findAllCategories();
    }

    public ProductDto findById(Integer id) {
        return productRepository.findProductById(id)
                .orElseThrow(() -> new IllegalArgumentException("Produsul nu exista"));
    }

    public ProductDto create(ProductCreateRequest request) {
        validateLevel(request.levelTarget());
        validateCategory(request.categoryId());
        return productRepository.createProduct(request);
    }

    public ProductDto update(Integer id, ProductUpdateRequest request) {
        validateLevel(request.levelTarget());
        validateCategory(request.categoryId());
        return productRepository.updateProduct(id, request);
    }

    public List<InventoryDto> inventory() {
        return productRepository.findInventory();
    }

    public InventoryDto updateInventory(Integer productId, InventoryUpdateRequest request) {
        return productRepository.updateInventory(productId, request);
    }

    private void validateLevel(String levelTarget) {
        if (!List.of("BEGINNER", "INTERMEDIATE", "ADVANCED", "ANY").contains(levelTarget)) {
            throw new IllegalArgumentException("levelTarget invalid");
        }
    }

    private void validateCategory(Integer categoryId) {
        if (categoryId == null || !productRepository.categoryExists(categoryId)) {
            throw new IllegalArgumentException("Categoria selectata nu exista");
        }
    }
}
