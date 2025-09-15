package com.lms.repository;

import com.lms.model.Student;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class StudentRepository {

    private final JdbcTemplate jdbc;

    public StudentRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    private static final RowMapper<Student> MAPPER = (rs, rowNum) -> {
        Student s = new Student();
        s.setStudentId(rs.getInt("Student_ID"));
        s.setClassId(rs.getInt("Class_ID"));
        s.setName(rs.getString("Name"));
        s.setEmail(rs.getString("Email"));
        s.setPassword(rs.getString("Password"));
        s.setPhotoPath(rs.getString("Photo_Path"));
        return s;
    };

    public List<Student> getAllStudents() {
        return jdbc.query("SELECT * FROM student ORDER BY Student_ID", MAPPER);
    }

    public Student findByEmail(String email) {
        List<Student> list = jdbc.query("SELECT * FROM student WHERE Email = ?", MAPPER, email);
        return list.isEmpty() ? null : list.get(0);
    }
    
    public Student findById(Integer id) {
        List<Student> list = jdbc.query("SELECT * FROM student WHERE Student_ID = ?", MAPPER, id);
        return list.isEmpty() ? null : list.get(0);
    }

    public int save(Student s) {
        return jdbc.update(
            "INSERT INTO student (Class_ID, Name, Email, Password, Photo_Path) VALUES (?,?,?,?,?)",
            s.getClassId(), s.getName(), s.getEmail(), s.getPassword(), s.getPhotoPath()
        );
    }
}
