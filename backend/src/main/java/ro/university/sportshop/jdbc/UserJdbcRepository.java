package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;
import ro.university.sportshop.dto.UserDto;

import java.sql.PreparedStatement;
import java.util.Optional;

@Repository
public class UserJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    private static final RowMapper<UserDto> USER_MAPPER = (rs, rowNum) -> new UserDto(
            rs.getInt("user_id"),
            rs.getString("email"),
            rs.getString("full_name"),
            rs.getString("role"),
            rs.getString("status"),
            rs.getTimestamp("created_at").toLocalDateTime()
    );

    public UserJdbcRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public UserDto createUser(String email, String passwordHash, String fullName) {
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement("""
                    INSERT INTO app_user (email, password_hash, full_name, role, status)
                    VALUES (?, ?, ?, 'USER', 'ACTIVE')
                    """, new String[]{"user_id"});
            ps.setString(1, email);
            ps.setString(2, passwordHash);
            ps.setString(3, fullName);
            return ps;
        }, keyHolder);
        return findById(keyHolder.getKey().intValue()).orElseThrow();
    }

    public boolean credentialsMatch(String email, String passwordHash) {
        Integer count = jdbcTemplate.queryForObject("""
                SELECT COUNT(*) FROM app_user
                WHERE email = ? AND password_hash = ? AND status = 'ACTIVE'
                """, Integer.class, email, passwordHash);
        return count != null && count > 0;
    }

    public Optional<UserDto> findByEmail(String email) {
        return jdbcTemplate.query("""
                SELECT user_id, email, full_name, role, status, created_at
                FROM app_user WHERE email = ?
                """, USER_MAPPER, email).stream().findFirst();
    }

    public Optional<UserDto> findById(Integer userId) {
        return jdbcTemplate.query("""
                SELECT user_id, email, full_name, role, status, created_at
                FROM app_user WHERE user_id = ?
                """, USER_MAPPER, userId).stream().findFirst();
    }
}
