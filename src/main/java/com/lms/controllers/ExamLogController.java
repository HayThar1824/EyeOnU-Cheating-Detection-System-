package com.lms.controllers;

import jakarta.servlet.http.HttpServletRequest;
import lombok.Data;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;

@RestController
@RequestMapping("/exam")
public class ExamLogController {

    private final JdbcTemplate jdbc;

    public ExamLogController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @PostMapping("/log")
    public void log(@RequestBody ExamEventDto dto,
                    @RequestHeader(value = "User-Agent", required = false) String ua,
                    HttpServletRequest req) {

        if (dto.examId == null || dto.userId == null || dto.type == null) return;

        jdbc.update("""
            INSERT INTO exam_events (exam_id, user_id, type, ts_client_ms, ts_server, user_agent, ip, extra_json)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        """,
            dto.examId,
            dto.userId,
            dto.type,
            dto.ts,
            java.sql.Timestamp.from(Instant.now()),
            (dto.userAgent != null ? dto.userAgent : ua),
            req.getRemoteAddr(),
            dto.extra  // JSON string or null
        );
    }

    @Data
    public static class ExamEventDto {
        public Integer examId;   // testId
        public Integer userId;   // studentId
        public String  type;     // 'tab_hidden', ...
        public Long    ts;       // epoch ms
        public String  userAgent;
        public String  extra;    // JSON string (optional)
    }
}
