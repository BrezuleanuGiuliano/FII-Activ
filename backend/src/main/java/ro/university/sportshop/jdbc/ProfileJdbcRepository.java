package ro.university.sportshop.jdbc;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import ro.university.sportshop.dto.ProfileDto;
import ro.university.sportshop.dto.ProfileUpdateRequest;

import java.sql.Date;
import java.util.Optional;

@Repository
public class ProfileJdbcRepository {
    private final JdbcTemplate jdbcTemplate;

    private static final RowMapper<ProfileDto> PROFILE_MAPPER = (rs, rowNum) -> new ProfileDto(
            rs.getInt("profile_id"),
            rs.getInt("user_id"),
            rs.getString("email"),
            rs.getString("full_name"),
            firstName(rs.getString("full_name")),
            lastName(rs.getString("full_name")),
            rs.getDate("birth_date") == null ? null : rs.getDate("birth_date").toLocalDate(),
            rs.getString("gender"),
            (Integer) rs.getObject("height_cm"),
            rs.getBigDecimal("weight_kg"),
            rs.getString("city"),
            rs.getString("phone"),
            rs.getString("occupation"),
            rs.getTimestamp("updated_at").toLocalDateTime()
    );

    public ProfileJdbcRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void createEmptyProfile(Integer userId) {
        jdbcTemplate.update("""
                INSERT INTO user_profile (user_id)
                VALUES (?)
                ON CONFLICT (user_id) DO NOTHING
                """, userId);
    }

    public Optional<ProfileDto> findByUserId(Integer userId) {
        return jdbcTemplate.query("""
                SELECT up.profile_id, up.user_id, au.email, au.full_name, up.birth_date, up.gender,
                       up.height_cm, up.weight_kg, up.city, up.phone, up.occupation, up.updated_at
                FROM user_profile up
                JOIN app_user au ON au.user_id = up.user_id
                WHERE up.user_id = ?
                """, PROFILE_MAPPER, userId).stream().findFirst();
    }

    public ProfileDto update(Integer userId, ProfileUpdateRequest request) {
        jdbcTemplate.update("""
                INSERT INTO user_profile (user_id, birth_date, gender, height_cm, weight_kg, city, phone, occupation, updated_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())
                ON CONFLICT (user_id) DO UPDATE SET
                  birth_date = EXCLUDED.birth_date,
                  gender = EXCLUDED.gender,
                  height_cm = EXCLUDED.height_cm,
                  weight_kg = EXCLUDED.weight_kg,
                  city = EXCLUDED.city,
                  phone = EXCLUDED.phone,
                  occupation = EXCLUDED.occupation,
                  updated_at = NOW()
                """,
                userId,
                request.birthDate() == null ? null : Date.valueOf(request.birthDate()),
                request.gender(),
                request.heightCm(),
                request.weightKg(),
                request.city(),
                request.phone(),
                request.occupation());
        return findByUserId(userId).orElseThrow();
    }

    private static String firstName(String fullName) {
        if (fullName == null || fullName.isBlank()) {
            return "";
        }
        return fullName.trim().split("\\s+", 2)[0];
    }

    private static String lastName(String fullName) {
        if (fullName == null || fullName.isBlank()) {
            return "";
        }
        String[] parts = fullName.trim().split("\\s+", 2);
        return parts.length > 1 ? parts[1] : "";
    }
}
