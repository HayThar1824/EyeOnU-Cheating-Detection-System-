package com.lms.repository;

import com.lms.model.AnswerSubmission;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.*;
import java.util.List;

@Repository
public class AnswerSubmissionRepository {

    private final JdbcTemplate jdbcTemplate;

    public AnswerSubmissionRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<AnswerSubmission> rowMapper = (rs, rowNum) -> {
        AnswerSubmission a = new AnswerSubmission();
        a.setAnswerId(rs.getInt("answer_id"));
        a.setStudentId(rs.getInt("student_id"));
        a.setTestId(rs.getInt("test_id"));
        a.setQuestionId(rs.getInt("question_id"));
        a.setAnswer(rs.getString("answer"));
        return a;
    };

    // Only columns that exist in your table
    private static final String BASE_SELECT = """
        SELECT
          Answer_Id   AS answer_id,
          Student_ID  AS student_id,
          Test_ID     AS test_id,
          Question_ID AS question_id,
          Answer      AS answer
        FROM student_answer
        """;

    public List<AnswerSubmission> findAll() {
        return jdbcTemplate.query(BASE_SELECT, rowMapper);
    }

    public AnswerSubmission findById(int studentId, int testId, int questionId) {
        String sql = BASE_SELECT + " WHERE Student_ID=? AND Test_ID=? AND Question_ID=?";
        return jdbcTemplate.queryForObject(sql, rowMapper, studentId, testId, questionId);
    }

    public List<AnswerSubmission> findByAnswerId(int answerId) {
        String sql = BASE_SELECT + " WHERE Answer_Id=?";
        return jdbcTemplate.query(sql, rowMapper, answerId);
    }

    public List<AnswerSubmission> findByStudentId(int studentId) {
        String sql = BASE_SELECT + " WHERE Student_ID=?";
        return jdbcTemplate.query(sql, rowMapper, studentId);
    }

    public List<AnswerSubmission> findByTestId(int testId) {
        String sql = BASE_SELECT + " WHERE Test_ID=?";
        return jdbcTemplate.query(sql, rowMapper, testId);
    }

    public int save(AnswerSubmission s) {
        final String sql = """
            INSERT INTO student_answer (Student_ID, Test_ID, Question_ID, Answer)
            VALUES (?,?,?,?)
            ON DUPLICATE KEY UPDATE
              Answer = VALUES(Answer)
            """;
        return jdbcTemplate.update(sql,
                s.getStudentId(),
                s.getTestId(),
                s.getQuestionId(),
                s.getAnswer()
        );
    }


    public int update(AnswerSubmission a) {
        String sql = """
            UPDATE student_answer
               SET Answer = ?
             WHERE Student_ID = ? AND Test_ID = ? AND Question_ID = ?
            """;
        return jdbcTemplate.update(sql,
            a.getAnswer(),
            a.getStudentId(),
            a.getTestId(),
            a.getQuestionId()
        );
    }


    public int delete(int studentId, int testId, int questionId) {
        String sql = "DELETE FROM student_answer WHERE Student_ID=? AND Test_ID=? AND Question_ID=?";
        return jdbcTemplate.update(sql, studentId, testId, questionId);
    }
}
