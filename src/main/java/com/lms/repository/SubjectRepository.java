package com.lms.repository;

import com.lms.model.Subject;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.stream.Collectors;

@Repository
public class SubjectRepository {

    private final JdbcTemplate jdbcTemplate;

    public SubjectRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Subject> rowMapper = new RowMapper<>() {
        @Override
        public Subject mapRow(ResultSet rs, int rowNum) throws SQLException {
            Subject subject = new Subject();
            subject.setSubjectId(rs.getInt("subject_id"));
            subject.setName(rs.getString("name"));
            return subject;
        }
    };

    // Find all subjects
    public List<Subject> findAll() {
        String sql = "SELECT * FROM subject ORDER BY subject_id ASC";
        return jdbcTemplate.query(sql, rowMapper);
    }

    // Find subject by ID
    public Subject findById(int subjectId) {
        String sql = "SELECT * FROM subject WHERE subject_id = ?";
        List<Subject> results = jdbcTemplate.query(sql, rowMapper, subjectId);
        return results.isEmpty() ? null : results.get(0);
    }

    // Fetch subjects by their IDs
    public List<Subject> findSubjectsByIds(List<Integer> subjectIds) {
        // Construct the SQL query with the correct placeholders for multiple subjectIds
        String placeholders = String.join(",", subjectIds.stream().map(id -> "?").collect(Collectors.toList()));
        String sql = "SELECT * FROM subject WHERE Subject_ID IN (" + placeholders + ")";
        
        // Execute the query with the subjectIds as parameters
        return jdbcTemplate.query(sql, subjectIds.toArray(), (rs, rowNum) -> {
            Subject subject = new Subject();
            subject.setSubjectId(rs.getInt("Subject_ID"));
            subject.setName(rs.getString("Name"));
            return subject;
        });
    }

    
    // Save new subject
    public int save(Subject subject) {
        String sql = "INSERT INTO subject (name) VALUES (?)";
        return jdbcTemplate.update(sql, subject.getName());
    }

    // Update existing subject
    public int update(Subject subject) {
        String sql = "UPDATE subject SET name = ? WHERE subject_id = ?";
        return jdbcTemplate.update(sql, subject.getName(), subject.getSubjectId());
    }

    // Delete subject
    public int delete(int subjectId) {
        String sql = "DELETE FROM subject WHERE subject_id = ?";
        return jdbcTemplate.update(sql, subjectId);
    }
}
