package com.lms.repository;

import com.lms.model.ESSAYQuestion;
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
public class EssayQuestionRepository {

    private final JdbcTemplate jdbcTemplate;

    public EssayQuestionRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<ESSAYQuestion> rowMapper = new RowMapper<>() {
        @Override
        public ESSAYQuestion mapRow(ResultSet rs, int rowNum) throws SQLException {
        	ESSAYQuestion q = new ESSAYQuestion();
            q.setId(rs.getInt("id"));
            q.setTestId(rs.getInt("test_id"));
            q.setSubjectId(rs.getInt("subject_id"));
            q.setQuestionText(rs.getString("question_text"));
            return q;
        }
    };

    public int save(ESSAYQuestion question) {
        String sql = "INSERT INTO essay_questions (test_id, subject_id, question_text) VALUES (?, ?, ?)";
        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, new String[]{"id"});
            ps.setInt(1, question.getTestId());
            if (question.getSubjectId() != null) {
                ps.setInt(2, question.getSubjectId());
            } else {
                ps.setNull(2, java.sql.Types.INTEGER);
            }
            ps.setString(3, question.getQuestionText());
            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue();
    }

    public List<ESSAYQuestion> findByTestId(int testId) {
        String sql = "SELECT * FROM essay_questions WHERE test_id = ?";
        return jdbcTemplate.query(sql, rowMapper, testId);
    }
}
