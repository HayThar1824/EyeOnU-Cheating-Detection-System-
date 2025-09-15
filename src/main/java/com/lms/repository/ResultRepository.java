package com.lms.repository;

import com.lms.model.ResultView;
import com.lms.model.ClassRoom;
import com.lms.model.Subject;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Timestamp;
import java.util.List;

@Repository
public class ResultRepository {

    private final JdbcTemplate jdbcTemplate;

    public ResultRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Fetch results with optional classId/subjectId filter
    public List<ResultView> findResults(Integer classId, Integer subjectId) {
        // NOTE: backtick `class` because it's a risky identifier in many SQL dialects.
        String sql = """
            SELECT
                s.Student_ID                AS student_id,
                ts.Test_ID                  AS test_id,
                s.Name                      AS student_name,
                c.Year                      AS class_name,
                sub.Name                    AS subject_name,
                ts.Total_Score              AS total_score,
                ts.Cheated                  AS cheated,
                ts.cheat_reason             AS cheat_reason,
                ts.Submission_Time          AS submission_time,
                ts.terminated_at            AS terminated_at
            FROM test_submission ts
            JOIN student s   ON ts.Student_ID = s.Student_ID
            JOIN `class` c   ON s.Class_ID    = c.Class_ID
            JOIN test t      ON ts.Test_ID    = t.Test_ID
            JOIN subject sub ON t.Subject_ID  = sub.Subject_ID
            WHERE (? IS NULL OR c.Class_ID = ?)
              AND (? IS NULL OR sub.Subject_ID = ?)
            ORDER BY ts.Submission_Time DESC
            """;

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            ResultView r = new ResultView();
            r.setStudentId(rs.getInt("student_id"));
            r.setTestId(rs.getInt("test_id"));

            r.setStudentName(rs.getString("student_name"));
            r.setClassName(rs.getString("class_name"));
            r.setSubjectName(rs.getString("subject_name"));

            r.setTotalScore(rs.getBigDecimal("total_score"));

            // MySQL BOOLEAN/TINYINT(1)  getBoolean() is fine, but handle NULL => false by default
            boolean cheated = rs.getBoolean("cheated");
            if (rs.wasNull()) cheated = false;
            r.setCheated(cheated);

            r.setCheatReason(rs.getString("cheat_reason"));

            Timestamp subTs = rs.getTimestamp("submission_time");
            r.setSubmissionTime(subTs != null ? subTs.toLocalDateTime() : null);

            Timestamp termTs = rs.getTimestamp("terminated_at");
            r.setTerminatedAt(termTs != null ? termTs.toLocalDateTime() : null);

            return r;
        }, classId, classId, subjectId, subjectId);
    }

    // Fetch all classes
    public List<ClassRoom> findAllClasses() {
        String sql = "SELECT Class_ID, Year, Section_or_Major FROM `class`";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            ClassRoom c = new ClassRoom();
            c.setClassId(rs.getInt("Class_ID"));
            c.setYear(rs.getString("Year"));
            c.setSectionOrMajor(rs.getString("Section_or_Major"));
            return c;
        });
    }

    // Fetch all subjects
    public List<Subject> findAllSubjects() {
        String sql = "SELECT Subject_ID, Name FROM subject";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Subject s = new Subject();
            s.setSubjectId(rs.getInt("Subject_ID"));
            s.setName(rs.getString("Name"));
            return s;
        });
    }
}
