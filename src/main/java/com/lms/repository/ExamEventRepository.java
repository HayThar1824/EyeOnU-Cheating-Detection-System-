package com.lms.repository;

import com.lms.model.ExamEventDto;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Timestamp;
import java.util.List;

@Repository
public class ExamEventRepository {

    private final JdbcTemplate jdbcTemplate;

    public ExamEventRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<ExamEventDto> findByTestAndStudent(Integer testId, Integer studentId) {
        String sql = """
            SELECT
                id,
                exam_id,
                user_id,
                type,
                ts_client_ms,
                ts_server,
                user_agent,
                ip,
                extra_json
            FROM exam_events     -- <== use exam_events (plural)
            WHERE exam_id = ?
              AND user_id = ?
            ORDER BY ts_server ASC
            """;

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            ExamEventDto e = new ExamEventDto();
            e.setId(rs.getInt("id"));
            e.setExamId(rs.getInt("exam_id"));
            e.setUserId(rs.getInt("user_id"));
            e.setType(rs.getString("type"));
            long ms = rs.getLong("ts_client_ms");
            e.setTsClientMs(rs.wasNull() ? null : ms);
            var ts = rs.getTimestamp("ts_server");
            e.setTsServer(ts != null ? ts.toLocalDateTime() : null);
            e.setUserAgent(rs.getString("user_agent"));
            e.setIp(rs.getString("ip"));
            e.setExtraJson(rs.getString("extra_json"));
            return e;
        }, testId, studentId);
    }

}
