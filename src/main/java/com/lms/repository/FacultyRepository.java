package com.lms.repository;

import com.lms.model.FacultyEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class FacultyRepository {

    private final JdbcTemplate jdbc;

    public FacultyRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    private static final RowMapper<FacultyEntity> MAPPER = (rs, rowNum) -> {
        FacultyEntity f = new FacultyEntity();
        f.setFacultyId(rs.getInt("Faculty_ID")); // 🔹 add this
        f.setName(rs.getString("Name"));
        return f;
    };


    public List<FacultyEntity> getAllFaculties() {
        return jdbc.query("SELECT * FROM faculty ORDER BY Faculty_ID", MAPPER);
    }

    public FacultyEntity findById(int id) {
        List<FacultyEntity> list = jdbc.query("SELECT * FROM faculty WHERE Faculty_ID = ?", MAPPER, id);
        return list.isEmpty() ? null : list.get(0);
    }

    public int save(FacultyEntity f) {
        return jdbc.update(
            "INSERT INTO faculty (Name) VALUES (?)",
            f.getName()
        );
    }
}
