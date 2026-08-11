package ro.university.sportshop.controller;

import org.springframework.web.bind.annotation.*;
import ro.university.sportshop.dto.ProductCategoryDto;
import ro.university.sportshop.dto.ProductDto;
import ro.university.sportshop.service.ProductService;

import java.util.List;

@RestController
@RequestMapping("/api/products")
public class ProductController {
    private final ProductService productService;

    public ProductController(ProductService productService) {
        this.productService = productService;
    }

    @GetMapping
    public List<ProductDto> all() {
        return productService.findAll();
    }

    @GetMapping("/categories")
    public List<ProductCategoryDto> categories() {
        return productService.findCategories();
    }

    @GetMapping("/{id}")
    public ProductDto byId(@PathVariable Integer id) {
        return productService.findById(id);
    }
}
