package com.lms.repository;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class ProctorRepository {

    private final JdbcTemplate jdbcTemplate;

    public ProctorRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    /** Insert or update a submission row with cheated=1, reason, and terminated_at=NOW().
     *  Requires a UNIQUE KEY on (student_id, test_id) for test_submission.
     *  If there is no such key, create it:
     *  ALTER TABLE test_submission ADD UNIQUE KEY uq_submission(student_id, test_id);
     */
    public int upsertCheatFlag(int studentId, int testId, String reason) {
        final String sql = 
            """

            INSERT INTO test_submission
                (student_id, test_id, submission_time, total_score, cheated, cheat_reason, terminated_at)
            VALUES
                (?, ?, NOW(), 0, 1, ?, NOW())
            ON DUPLICATE KEY UPDATE
                cheated = VALUES(cheated),
                cheat_reason = VALUES(cheat_reason),
                terminated_at = VALUES(terminated_at);
            """;
        return jdbcTemplate.update(sql, studentId, testId, reason);
    }

    /** Has this attempt already been terminated by the proctor? */
    public boolean existsCheated(int studentId, int testId) {
        final String sql = 
            """

            SELECT COUNT(*) FROM test_submission
            WHERE student_id = ? AND test_id = ? AND cheated = 1
            """;
        Integer c = jdbcTemplate.queryForObject(sql, Integer.class, studentId, testId);
        return c != null && c > 0;
    }
}
