package com.lms.repository;

import com.lms.model.TestSubmission;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class TestSubmissionRepository {

    private final JdbcTemplate jdbcTemplate;

    public TestSubmissionRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<TestSubmission> rowMapper = new RowMapper<>() {
        @Override
        public TestSubmission mapRow(ResultSet rs, int rowNum) throws SQLException {
            TestSubmission ts = new TestSubmission();
            ts.setStudentId(rs.getInt("student_id"));
            ts.setTestId(rs.getInt("test_id"));
            ts.setSubmissionTime(rs.getTimestamp("submission_time").toLocalDateTime());
            ts.setTotalScore(rs.getBigDecimal("total_score"));
            ts.setCheated(rs.getBoolean("cheated"));
            ts.setMarked(rs.getBoolean("marked"));
            return ts;
        }
    };
    public boolean existsByStudentIdAndTestId(int studentId, int testId) {
        String sql = "SELECT COUNT(*) FROM test_submission WHERE student_id = ? AND test_id = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, studentId, testId);
        return count != null && count > 0;
    }
    
    public boolean isMarked(int studentId, int testId) {
        String sql = "SELECT marked FROM test_submission WHERE student_id = ? AND test_id = ?";
        Boolean marked = jdbcTemplate.queryForObject(sql, Boolean.class, studentId, testId);
        return marked != null && marked;
    }

    
    public int saveFromEssayAnswer(int studentId, int testId, java.math.BigDecimal marks) {
        String sql = "INSERT INTO test_submission (student_id, test_id, submission_time, total_score, cheated, marked) " +
                     "SELECT student_id, test_id, submission_time, ?, 0, 0" +
                     "FROM student_answer " +
                     "WHERE student_id = ? AND test_id = ?";
        return jdbcTemplate.update(sql, marks, studentId, testId);
    }
    

    // Find all submissions
    public List<TestSubmission> findAll() {
        String sql = "SELECT * FROM test_submission";
        return jdbcTemplate.query(sql, rowMapper);
    }

    // Find by studentId and testId
    public TestSubmission findById(int studentId, int testId) {
        String sql = "SELECT * FROM test_submission WHERE student_id = ? AND test_id = ?";
        return jdbcTemplate.queryForObject(sql, rowMapper, studentId, testId);
    }

    // Save new submission
    public int save(TestSubmission submission) {
        // Check if this submission already exists to prevent duplicates
        String checkSql = "SELECT COUNT(*) FROM test_submission WHERE student_id = ? AND test_id = ?";
        Integer count = jdbcTemplate.queryForObject(checkSql, Integer.class, submission.getStudentId(), submission.getTestId());
        
        // If the submission already exists, don't insert a new one
        if (count != null && count > 0) {
            return 0;  // or simply return, indicating no insertion
        }
        
        String sql = "INSERT INTO test_submission (student_id, test_id, submission_time, total_score, cheated, marked) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        return jdbcTemplate.update(sql,
                submission.getStudentId(),
                submission.getTestId(),
                submission.getSubmissionTime(),
                submission.getTotalScore(),
                submission.getCheated(),
                submission.getMarked());
    }


    // Update submission
    public int update(TestSubmission submission) {
        String sql = "UPDATE test_submission SET submission_time = ?, total_score = ?, cheated = ?, marked = ? " +
                     "WHERE student_id = ? AND test_id = ?";
        return jdbcTemplate.update(sql,
                submission.getSubmissionTime(),
                submission.getTotalScore(),
                submission.getCheated(),
                submission.getMarked(),
                submission.getStudentId(),
                submission.getTestId());

    }

    // Delete submission
    public int delete(int studentId, int testId) {
        String sql = "DELETE FROM test_submission WHERE student_id = ? AND test_id = ?";
        return jdbcTemplate.update(sql, studentId, testId);
    }

    // Find all submissions for a student
    public List<TestSubmission> findByStudentId(int studentId) {
        String sql = "SELECT * FROM test_submission WHERE student_id = ?";
        return jdbcTemplate.query(sql, rowMapper, studentId);
    }

 // Find all submissions for a test
    public List<TestSubmission> findByTestId(int testId) {
        String sql = "SELECT * FROM test_submission WHERE test_id = ?";
        return jdbcTemplate.query(sql, rowMapper, testId);
    }
    
    // Find all submissions for a uncheated and unmarked
    public List<TestSubmission> findByNotCheatedNotMarked() {
        String sql = "SELECT * FROM test_submission WHERE cheated = 0 AND marked = 0";
        return jdbcTemplate.query(sql, rowMapper);
    }

}
