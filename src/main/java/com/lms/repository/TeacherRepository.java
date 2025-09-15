package com.lms.repository;

import com.lms.model.Teacher;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class TeacherRepository {

    private final JdbcTemplate jdbc;

    public TeacherRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    private static final RowMapper<Teacher> MAPPER = (rt, rowNum) -> {
        Teacher t = new Teacher();
        t.setTeacherId(rt.getInt("Teacher_ID"));        
        t.setFacultyId(rt.getInt("Faculty_ID"));
        t.setName(rt.getString("Name"));
        t.setEmail(rt.getString("Email"));
        t.setPassword(rt.getString("Password"));
        t.setPhotoPath(rt.getString("Photo_Path"));
        return t;
    };

    public List<Teacher> getAllTeachers() {
        return jdbc.query("SELECT * FROM teacher ORDER BY Teacher_ID", MAPPER);
    }
    
    public Teacher findById(int teacherId) {
        List<Teacher> list = jdbc.query(
            "SELECT * FROM teacher WHERE Teacher_ID = ?",
            MAPPER,
            teacherId
        );
        return list.isEmpty() ? null : list.get(0);
    }

    public Teacher findByEmail(String email) {
        List<Teacher> list = jdbc.query("SELECT * FROM teacher WHERE Email = ?", MAPPER, email);
        return list.isEmpty() ? null : list.get(0);
    }

    public int save(Teacher t) {
        return jdbc.update(
            "INSERT INTO teacher (Faculty_ID, Name, Email, Password, Photo_Path) VALUES (?,?,?,?,?)",
            t.getFacultyId(), t.getName(), t.getEmail(), t.getPassword(), t.getPhotoPath()
        );
    }
}
