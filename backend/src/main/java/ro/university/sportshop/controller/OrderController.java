package ro.university.sportshop.controller;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import ro.university.sportshop.dto.CreateOrderRequest;
import ro.university.sportshop.dto.OrderDto;
import ro.university.sportshop.service.OrderService;

import java.util.List;

@RestController
@RequestMapping("/api/orders")
public class OrderController {
    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @PostMapping("/from-package/{packageId}")
    public OrderDto fromPackage(@RequestParam Integer userId, @PathVariable Integer packageId) {
        return orderService.placeFromPackage(userId, packageId);
    }

    @PostMapping
    public OrderDto fromItems(@RequestParam Integer userId, @Valid @RequestBody CreateOrderRequest request) {
        return orderService.placeFromItems(userId, request);
    }

    @GetMapping("/my")
    public List<OrderDto> myOrders(@RequestParam Integer userId) {
        return orderService.myOrders(userId);
    }
}
