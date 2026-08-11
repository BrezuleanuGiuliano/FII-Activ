package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;
import ro.university.sportshop.dto.*;

import java.sql.PreparedStatement;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Repository
public class ProductJdbcRepository {
    private final JdbcTemplate jdbcTemplate;
    private final NamedParameterJdbcTemplate namedParameterJdbcTemplate;

    private static final RowMapper<ProductDto> PRODUCT_MAPPER = (rs, rowNum) -> new ProductDto(
            rs.getInt("product_id"),
            rs.getInt("category_id"),
            rs.getString("category_name"),
            rs.getString("name"),
            rs.getString("brand"),
            rs.getString("description"),
            rs.getBigDecimal("price"),
            rs.getString("level_target"),
            rs.getBoolean("active"),
            rs.getTimestamp("created_at").toLocalDateTime()
    );

    private static final RowMapper<InventoryDto> INVENTORY_MAPPER = (rs, rowNum) -> new InventoryDto(
            rs.getInt("inventory_id"),
            rs.getInt("product_id"),
            rs.getString("product_name"),
            rs.getInt("quantity"),
            rs.getInt("min_quantity"),
            rs.getTimestamp("updated_at").toLocalDateTime()
    );

    private static final RowMapper<ProductCategoryDto> CATEGORY_MAPPER = (rs, rowNum) -> new ProductCategoryDto(
            rs.getInt("category_id"),
            rs.getString("name"),
            rs.getObject("parent_category_id", Integer.class)
    );

    public ProductJdbcRepository(JdbcTemplate jdbcTemplate, NamedParameterJdbcTemplate namedParameterJdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        this.namedParameterJdbcTemplate = namedParameterJdbcTemplate;
    }

    public List<ProductDto> findAllProducts() {
        return jdbcTemplate.query("""
                SELECT p.product_id, p.category_id, pc.name AS category_name, p.name, p.brand, p.description,
                       p.price, p.level_target, p.active, p.created_at
                FROM product p
                JOIN product_category pc ON pc.category_id = p.category_id
                ORDER BY p.name
                """, PRODUCT_MAPPER);
    }

    public List<ProductCategoryDto> findAllCategories() {
        return jdbcTemplate.query("""
                SELECT category_id, name, NULL::integer AS parent_category_id
                FROM product_category
                ORDER BY name
                """, CATEGORY_MAPPER);
    }

    public boolean categoryExists(Integer categoryId) {
        Integer count = jdbcTemplate.queryForObject("""
                SELECT COUNT(*)
                FROM product_category
                WHERE category_id = ?
                """, Integer.class, categoryId);
        return count != null && count > 0;
    }

    public Optional<ProductDto> findProductById(Integer productId) {
        return namedParameterJdbcTemplate.query("""
                SELECT p.product_id, p.category_id, pc.name AS category_name, p.name, p.brand, p.description,
                       p.price, p.level_target, p.active, p.created_at
                FROM product p
                JOIN product_category pc ON pc.category_id = p.category_id
                WHERE p.product_id = :productId
                """, Map.of("productId", productId), PRODUCT_MAPPER).stream().findFirst();
    }

    public ProductDto createProduct(ProductCreateRequest request) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement("""
                    INSERT INTO product (category_id, name, brand, description, price, level_target, active)
                    VALUES (?, ?, ?, ?, ?, ?, ?)
                    """, new String[]{"product_id"});
            ps.setInt(1, request.categoryId());
            ps.setString(2, request.name());
            ps.setString(3, request.brand());
            ps.setString(4, request.description());
            ps.setBigDecimal(5, request.price());
            ps.setString(6, request.levelTarget());
            ps.setBoolean(7, request.active() == null || request.active());
            return ps;
        }, keyHolder);
        Integer productId = keyHolder.getKey().intValue();
        jdbcTemplate.update("INSERT INTO inventory (product_id, quantity, min_quantity) VALUES (?, 0, 0)", productId);
        return findProductById(productId).orElseThrow();
    }

    public ProductDto updateProduct(Integer productId, ProductUpdateRequest request) {
        int updated = jdbcTemplate.update("""
                UPDATE product
                SET category_id = ?, name = ?, brand = ?, description = ?, price = ?, level_target = ?, active = ?
                WHERE product_id = ?
                """,
                request.categoryId(),
                request.name(),
                request.brand(),
                request.description(),
                request.price(),
                request.levelTarget(),
                request.active() == null || request.active(),
                productId);
        if (updated == 0) {
            throw new IllegalArgumentException("Produsul nu exista");
        }
        return findProductById(productId).orElseThrow();
    }

    public List<InventoryDto> findInventory() {
        return jdbcTemplate.query("""
                SELECT i.inventory_id, i.product_id, p.name AS product_name, i.quantity, i.min_quantity, i.updated_at
                FROM inventory i
                JOIN product p ON p.product_id = i.product_id
                ORDER BY p.name
                """, INVENTORY_MAPPER);
    }

    public InventoryDto updateInventory(Integer productId, InventoryUpdateRequest request) {
        int updated = jdbcTemplate.update("""
                UPDATE inventory
                SET quantity = ?, min_quantity = ?
                WHERE product_id = ?
                """, request.quantity(), request.minQuantity(), productId);
        if (updated == 0) {
            throw new IllegalArgumentException("Inventarul pentru produs nu exista");
        }
        return jdbcTemplate.query("""
                SELECT i.inventory_id, i.product_id, p.name AS product_name, i.quantity, i.min_quantity, i.updated_at
                FROM inventory i
                JOIN product p ON p.product_id = i.product_id
                WHERE i.product_id = ?
                """, INVENTORY_MAPPER, productId).stream().findFirst().orElseThrow();
    }
}
