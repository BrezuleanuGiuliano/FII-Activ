package ro.university.sportshop.controller;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import ro.university.sportshop.dto.*;
import ro.university.sportshop.service.AdminReportService;
import ro.university.sportshop.service.OrderService;
import ro.university.sportshop.service.ProductService;
import ro.university.sportshop.service.UserAccessService;

import java.util.List;

@RestController
@RequestMapping("/api/admin")
public class AdminController {
    private final ProductService productService;
    private final AdminReportService reportService;
    private final OrderService orderService;
    private final UserAccessService userAccessService;

    public AdminController(ProductService productService, AdminReportService reportService, OrderService orderService, UserAccessService userAccessService) {
        this.productService = productService;
        this.reportService = reportService;
        this.orderService = orderService;
        this.userAccessService = userAccessService;
    }

    @GetMapping("/products")
    public List<ProductDto> products(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return productService.findAll();
    }

    @PostMapping("/products")
    public ProductDto createProduct(@RequestHeader(value = "X-User-Id", required = false) Integer userId,
                                    @Valid @RequestBody ProductCreateRequest request) {
        userAccessService.requireAdmin(userId);
        return productService.create(request);
    }

    @PutMapping("/products/{id}")
    public ProductDto updateProduct(@RequestHeader(value = "X-User-Id", required = false) Integer userId,
                                    @PathVariable Integer id,
                                    @Valid @RequestBody ProductUpdateRequest request) {
        userAccessService.requireAdmin(userId);
        return productService.update(id, request);
    }

    @GetMapping("/inventory")
    public List<InventoryDto> inventory(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return productService.inventory();
    }

    @PutMapping("/inventory/{productId}")
    public InventoryDto updateInventory(@RequestHeader(value = "X-User-Id", required = false) Integer userId,
                                        @PathVariable Integer productId,
                                        @Valid @RequestBody InventoryUpdateRequest request) {
        userAccessService.requireAdmin(userId);
        return productService.updateInventory(productId, request);
    }

    @GetMapping("/orders")
    public List<OrderDto> orders(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return orderService.allOrders();
    }

    @PutMapping("/orders/{orderId}/status")
    public OrderDto updateOrderStatus(@RequestHeader(value = "X-User-Id", required = false) Integer userId,
                                      @PathVariable Integer orderId,
                                      @RequestParam String status) {
        userAccessService.requireAdmin(userId);
        return orderService.updateStatus(orderId, status);
    }

    @GetMapping("/reports/top-sports")
    public List<TopSportReportDto> topSports(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return reportService.topSports();
    }

    @GetMapping("/reports/revenue-by-sport")
    public List<RevenueBySportReportDto> revenueBySport(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return reportService.revenueBySport();
    }

    @GetMapping("/reports/stock-alerts")
    public List<LowStockProductDto> stockAlerts(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return reportService.lowStockProducts();
    }

    @GetMapping("/reports/user-level-distribution")
    public List<UserLevelDistributionDto> userLevelDistribution(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return reportService.userLevelDistribution();
    }

    @GetMapping("/reports/budget-vs-order-value")
    public BudgetVsOrderValueDto budgetVsOrderValue(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return reportService.budgetVsOrderValue();
    }

    @GetMapping("/reports/recommendation-conversion")
    public List<RecommendationConversionDto> recommendationConversion(@RequestHeader(value = "X-User-Id", required = false) Integer userId) {
        userAccessService.requireAdmin(userId);
        return reportService.recommendationConversion();
    }
}
