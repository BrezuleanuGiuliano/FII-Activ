package ro.university.sportshop.service;

import org.springframework.stereotype.Service;
import ro.university.sportshop.dto.CreateOrderRequest;
import ro.university.sportshop.dto.OrderDto;
import ro.university.sportshop.jdbc.OrderJdbcRepository;

import java.util.List;

@Service
public class OrderService {
    private final UserAccessService userAccessService;
    private final OrderJdbcRepository orderRepository;

    public OrderService(UserAccessService userAccessService, OrderJdbcRepository orderRepository) {
        this.userAccessService = userAccessService;
        this.orderRepository = orderRepository;
    }

    public OrderDto placeFromPackage(Integer userId, Integer packageId) {
        userAccessService.requireCustomerUser(userId);
        Integer orderId = orderRepository.callPlaceOrderFromPackage(userId, packageId);
        return orderRepository.findById(orderId).orElseThrow();
    }

    public OrderDto placeFromItems(Integer userId, CreateOrderRequest request) {
        userAccessService.requireCustomerUser(userId);
        Integer orderId = orderRepository.callPlaceOrderFromItems(userId, request);
        return orderRepository.findById(orderId).orElseThrow();
    }

    public List<OrderDto> myOrders(Integer userId) {
        userAccessService.requireCustomerUser(userId);
        return orderRepository.findOrdersByUserId(userId);
    }

    public List<OrderDto> allOrders() {
        return orderRepository.findAllOrders();
    }

    public OrderDto updateStatus(Integer orderId, String status) {
        if (!"CREATED".equals(status) && !"PAID".equals(status) && !"CANCELLED".equals(status)) {
            throw new IllegalArgumentException("Status comanda invalid");
        }
        return orderRepository.updateStatus(orderId, status);
    }
}
