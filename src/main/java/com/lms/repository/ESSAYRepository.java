package com.lms.repository;

import com.lms.model.ESSAYQuestion;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ESSAYRepository {

    private final JdbcTemplate jdbcTemplate;

    public ESSAYRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // RowMapper to map ResultSet to ESSAYQuestion
    private final RowMapper<ESSAYQuestion> rowMapper = (rs, rowNum) -> {
        ESSAYQuestion q = new ESSAYQuestion();
        q.setId(rs.getInt("id"));
        q.setQuestionText(rs.getString("question_text"));
        q.setSubjectId(rs.getInt("subject_id"));
        q.setTestId(rs.getInt("test_id"));
        return q;
    };

    // Get all MCQs by testId
    public List<ESSAYQuestion> findByTestId(Integer testId) {
        String sql = "SELECT * FROM essay_questions WHERE test_id = ?";
        return jdbcTemplate.query(sql, rowMapper, testId);
    }

    // Optional: add save, update, delete methods if needed
    public void save(ESSAYQuestion question) {
        String sql = "INSERT INTO essay_questions (question_text, subject_id, test_id) VALUES (?, ?, ?)";
        jdbcTemplate.update(sql,
                question.getQuestionText(),
                question.getSubjectId(),
                question.getTestId());
    }
}
