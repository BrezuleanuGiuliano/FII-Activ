package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import ro.university.sportshop.dto.CreateOrderRequest;
import ro.university.sportshop.dto.OrderDto;
import ro.university.sportshop.dto.OrderItemDto;

import java.util.List;
import java.util.Optional;

@Repository
public class OrderJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    private static final RowMapper<OrderHeader> ORDER_MAPPER = (rs, rowNum) -> new OrderHeader(
            rs.getInt("order_id"),
            rs.getInt("user_id"),
            (Integer) rs.getObject("package_id"),
            rs.getString("status"),
            rs.getBigDecimal("total_amount"),
            rs.getTimestamp("created_at").toLocalDateTime()
    );

    private static final RowMapper<OrderItemDto> ITEM_MAPPER = (rs, rowNum) -> new OrderItemDto(
            rs.getInt("order_item_id"),
            rs.getInt("product_id"),
            rs.getString("product_name"),
            rs.getInt("quantity"),
            rs.getBigDecimal("unit_price")
    );

    public OrderJdbcRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Integer callPlaceOrderFromPackage(Integer userId, Integer packageId) {
        return jdbcTemplate.queryForObject(
                "SELECT place_order_from_package(?, ?)",
                Integer.class,
                userId,
                packageId
        );
    }

    public Integer callPlaceOrderFromItems(Integer userId, CreateOrderRequest request) {
        String itemsJson = request.items().stream()
                .map(item -> "{\"productId\":" + item.productId() + ",\"quantity\":" + item.quantity() + "}")
                .collect(java.util.stream.Collectors.joining(",", "[", "]"));
        return jdbcTemplate.queryForObject(
                "SELECT place_order_from_items(?, ?::jsonb)",
                Integer.class,
                userId,
                itemsJson
        );
    }

    public List<OrderDto> findOrdersByUserId(Integer userId) {
        return jdbcTemplate.query("""
                SELECT order_id, user_id, package_id, status, total_amount, created_at
                FROM customer_order
                WHERE user_id = ?
                ORDER BY created_at DESC
                """, ORDER_MAPPER, userId).stream()
                .map(header -> header.toDto(findOrderItems(header.orderId())))
                .toList();
    }

    public List<OrderDto> findAllOrders() {
        return jdbcTemplate.query("""
                SELECT order_id, user_id, package_id, status, total_amount, created_at
                FROM customer_order
                ORDER BY created_at DESC
                """, ORDER_MAPPER).stream()
                .map(header -> header.toDto(findOrderItems(header.orderId())))
                .toList();
    }

    public Optional<OrderDto> findById(Integer orderId) {
        return jdbcTemplate.query("""
                SELECT order_id, user_id, package_id, status, total_amount, created_at
                FROM customer_order
                WHERE order_id = ?
                """, ORDER_MAPPER, orderId).stream()
                .findFirst()
                .map(header -> header.toDto(findOrderItems(orderId)));
    }

    public OrderDto updateStatus(Integer orderId, String status) {
        int updated = jdbcTemplate.update("""
                UPDATE customer_order
                SET status = ?
                WHERE order_id = ?
                """, status, orderId);
        if (updated == 0) {
            throw new IllegalArgumentException("Comanda nu exista");
        }
        return findById(orderId).orElseThrow();
    }

    public List<OrderItemDto> findOrderItems(Integer orderId) {
        return jdbcTemplate.query("""
                SELECT oi.order_item_id, oi.product_id, p.name AS product_name, oi.quantity, oi.unit_price
                FROM order_item oi
                JOIN product p ON p.product_id = oi.product_id
                WHERE oi.order_id = ?
                ORDER BY p.name
                """, ITEM_MAPPER, orderId);
    }

    private record OrderHeader(
            Integer orderId,
            Integer userId,
            Integer packageId,
            String status,
            java.math.BigDecimal totalAmount,
            java.time.LocalDateTime createdAt
    ) {
        OrderDto toDto(List<OrderItemDto> items) {
            return new OrderDto(orderId, userId, packageId, status, totalAmount, createdAt, items);
        }
    }
}
