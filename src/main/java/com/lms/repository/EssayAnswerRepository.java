package com.lms.repository;

import com.lms.dto.EssayAnswerDTO;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class EssayAnswerRepository {
    private final JdbcTemplate jdbcTemplate;

    public EssayAnswerRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<EssayAnswerDTO> findAllEssayAnswers() {
        String sql = "SELECT sea.answer_id, sea.student_id, sea.test_id, sea.question_id, sea.answer, " +
                     "s.Name AS student_name, t.Test_title AS test_title " +
                     "FROM student_answer sea " +
                     "JOIN student s ON sea.student_id = s.Student_ID " +
                     "JOIN test t ON sea.test_id = t.Test_ID";

        return jdbcTemplate.query(sql, new RowMapper<EssayAnswerDTO>() {
            @Override
            public EssayAnswerDTO mapRow(ResultSet rs, int rowNum) throws SQLException {
                EssayAnswerDTO dto = new EssayAnswerDTO();
                dto.setStudentId(rs.getInt("student_id"));
                dto.setTestId(rs.getInt("test_id"));
                dto.setAnswerText(rs.getString("answer"));
                dto.setStudentName(rs.getString("student_name"));
                dto.setTestTitle(rs.getString("test_title"));
                return dto;
            }
        });
    }

    public EssayAnswerDTO findByStudentAndTest(int studentId, int testId) {
        String sql = "SELECT sea.student_id, sea.test_id, sea.answer, " +
                     "s.Name AS student_name, t.Test_title AS test_title, " +
                     "ts.total_score, ts.marked " +
                     "FROM student_answer sea " +
                     "JOIN student s ON sea.student_id = s.Student_ID " +
                     "JOIN test t ON sea.test_id = t.Test_ID " +
                     "LEFT JOIN test_submission ts ON ts.student_id = sea.student_id AND ts.test_id = sea.test_id " +
                     "WHERE sea.student_id = ? AND sea.test_id = ?";

        return jdbcTemplate.queryForObject(sql, new Object[]{studentId, testId}, (rs, rowNum) -> {
            EssayAnswerDTO dto = new EssayAnswerDTO();
            dto.setStudentId(rs.getInt("student_id"));
            dto.setTestId(rs.getInt("test_id"));
            dto.setAnswerText(rs.getString("answer"));
            dto.setStudentName(rs.getString("student_name"));
            dto.setTestTitle(rs.getString("test_title"));
            dto.setTotalScore(rs.getBigDecimal("total_score") == null ? 0 : rs.getBigDecimal("total_score").intValue());
            return dto;
        });
    }

}
