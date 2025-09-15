package com.lms.repository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository
public class TestSubmissionRepositoryImpl implements TestSubmissionRepositoryCustom {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public List<Map<String, Object>> findAllSubmissionsWithDetails() {
        String sql = "SELECT ts.student_id, s.name AS student_name, " +
                     "ts.test_id, t.title AS test_title, ts.submission_time, ts.total_score " +
                     "FROM student_answer ts " +  // Your answers table
                     "JOIN students s ON ts.student_id = s.id " +
                     "JOIN tests t ON ts.test_id = t.id";
        return jdbcTemplate.queryForList(sql);
    }
}
