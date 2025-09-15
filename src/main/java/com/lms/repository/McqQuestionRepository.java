package com.lms.repository;

import com.lms.model.MCQQuestion;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class McqQuestionRepository {

    private final JdbcTemplate jdbcTemplate;

    @Autowired
    public McqQuestionRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // RowMapper for MCQ Question
    private final RowMapper<MCQQuestion> rowMapper = new RowMapper<>() {
        @Override
        public MCQQuestion mapRow(ResultSet rs, int rowNum) throws SQLException {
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
        }
    };
 // Count MCQs for a given test
    public int countByTestId(int testId) {
        String sql = "SELECT COUNT(*) FROM mcq_questions WHERE test_id = ?";
        return jdbcTemplate.queryForObject(sql, Integer.class, testId);
    }

    // Save new MCQ question and return generated ID
    public int save(MCQQuestion question) {
        String sql = "INSERT INTO mcq_questions (question_text, option_a, option_b, option_c, option_d, correct_answer, subject_id, test_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, new String[]{"id"});
            ps.setString(1, question.getQuestionText());
            ps.setString(2, question.getOptionA());
            ps.setString(3, question.getOptionB());
            ps.setString(4, question.getOptionC());
            ps.setString(5, question.getOptionD());
            ps.setString(6, question.getCorrectAnswer());

            // ? handle null subjectId
            if (question.getSubjectId() != null) {
                ps.setInt(7, question.getSubjectId());
            } else {
                ps.setNull(7, java.sql.Types.INTEGER);
            }

            ps.setInt(8, question.getTestId());
            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue();
    }


    // Optional: retrieve all MCQs for a test
    public List<MCQQuestion> findByTestId(int testId) {
        String sql = "SELECT * FROM mcq_questions WHERE test_id = ?";
        return jdbcTemplate.query(sql, rowMapper, testId);
    }
}
