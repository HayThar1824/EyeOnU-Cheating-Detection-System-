package com.lms.repository;

import com.lms.model.ClassEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ClassRepository {

    private final JdbcTemplate jdbc;

    public ClassRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    private static final RowMapper<ClassEntity> MAPPER = (rs, rowNum) -> {
        ClassEntity c = new ClassEntity();
        c.setClassId(rs.getInt("Class_ID"));
        c.setYear(rs.getString("Year"));
        c.setSectionOrMajor(rs.getString("Section_or_Major"));
        return c;
    };

    public List<ClassEntity> getAllClasses() {
        return jdbc.query("SELECT * FROM class ORDER BY Class_ID", MAPPER);
    }

    public ClassEntity findById(int id) {
        List<ClassEntity> list = jdbc.query("SELECT * FROM class WHERE Class_ID = ?", MAPPER, id);
        return list.isEmpty() ? null : list.get(0);
    }

    public int save(ClassEntity c) {
        return jdbc.update(
            "INSERT INTO class (Year, Section_or_Major) VALUES (?, ?)",
            c.getYear(), c.getSectionOrMajor()
        );
    }
}
