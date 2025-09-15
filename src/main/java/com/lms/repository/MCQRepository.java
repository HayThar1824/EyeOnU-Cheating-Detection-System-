package com.lms.repository;

import com.lms.model.MCQQuestion;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class MCQRepository {

    private final JdbcTemplate jdbcTemplate;

    public MCQRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // RowMapper to map ResultSet to MCQQuestion
    private final RowMapper<MCQQuestion> rowMapper = (rs, rowNum) -> {
        MCQQuestion q = new MCQQuestion();
        q.setId(rs.getInt("id"));
        q.setQuestionText(rs.getString("question_text"));
        q.setOptionA(rs.getString("option_a"));
        q.setOptionB(rs.getString("option_b"));
        q.setOptionC(rs.getString("option_c"));
        q.setOptionD(rs.getString("option_d"));
        q.setCorrectAnswer(rs.getString("correct_answer"));
        q.setSubjectId(rs.getInt("subject_id"));
        q.setTestId(rs.getInt("test_id"));
        return q;
    };

    // Get all MCQs by testId
    public List<MCQQuestion> findByTestId(Integer testId) {
        String sql = "SELECT * FROM mcq_questions WHERE test_id = ?";
        return jdbcTemplate.query(sql, rowMapper, testId);
    }

    // Optional: add save, update, delete methods if needed
    public void save(MCQQuestion question) {
        String sql = "INSERT INTO mcq_questions (question_text, option_a, option_b, option_c, option_d, correct_answer, subject_id, test_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql,
                question.getQuestionText(),
                question.getOptionA(),
                question.getOptionB(),
                question.getOptionC(),
                question.getOptionD(),
                question.getCorrectAnswer(),
                question.getSubjectId(),
                question.getTestId());
    }
}
