package com.lms.repository;

import com.lms.model.Admin;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository

public class AdminRepository {
	private final JdbcTemplate jdbc;

    public AdminRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    private static final RowMapper<Admin> MAPPER = (ra, rowNum) -> {
        Admin a = new Admin();
        a.setName(ra.getString("Name"));
        a.setEmail(ra.getString("Email"));
        a.setPassword(ra.getString("Password"));
        a.setPhotoPath(ra.getString("Photo_Path"));
        return a;
    };

    public List<Admin> getAllAdmins() {
        return jdbc.query("SELECT * FROM admin ORDER BY Admin_ID", MAPPER);
    }

    public Admin findByEmail(String email) {
        List<Admin> list = jdbc.query("SELECT * FROM admin WHERE Email = ?", MAPPER, email);
        return list.isEmpty() ? null : list.get(0);
    }

    public int save(Admin a) {
        return jdbc.update(
            "INSERT INTO admin (Name, Email, Password, Photo_Path) VALUES (?,?,?,?)",
            a.getName(), a.getEmail(), a.getPassword(), a.getPhotoPath()
        );
    }

}
