package com.lms.repository;

import com.lms.model.Test;
import com.lms.model.TestType;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.simple.SimpleJdbcInsert;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Repository
public class TestRepository {

    private final JdbcTemplate jdbcTemplate;
    private final SimpleJdbcInsert insertTest;

    public TestRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        this.insertTest = new SimpleJdbcInsert(jdbcTemplate)
                .withTableName("test")
                .usingGeneratedKeyColumns("Test_ID");
    }

    // Fetch tests by teacher ID
    public List<Test> getTestsByTeacherId(
            Set<Integer> classIds,
            Integer teacherId,
            Integer classIdFilter,
            Integer subjectIdFilter) {

        if (classIds == null || classIds.isEmpty()) {
            return List.of();
        }

        // Build IN (?, ?, ?)
        String placeholders = classIds.stream()
                .map(id -> "?")
                .collect(java.util.stream.Collectors.joining(","));

        StringBuilder sql = new StringBuilder(
            "SELECT t.Test_ID, t.Test_title, t.Teacher_ID, t.Class_ID, t.Subject_ID, t.date, " +
            "       c.Year AS ClassName, s.Name AS SubjectName " +
            "FROM test t " +
            "JOIN class c   ON t.Class_ID = c.Class_ID " +
            "JOIN subject s ON t.Subject_ID = s.Subject_ID " +
            "WHERE t.Class_ID IN (" + placeholders + ") "
        );

        // Args in order: first all classIds for the IN clause
        java.util.List<Object> args = new java.util.ArrayList<>(classIds);

        // Optional filters
        if (classIdFilter != null) {
            sql.append("AND t.Class_ID = ? ");
            args.add(classIdFilter);
        }
        if (subjectIdFilter != null) {
            sql.append("AND t.Subject_ID = ? ");
            args.add(subjectIdFilter);
        }

        sql.append("ORDER BY t.Test_ID DESC");

        // Debugging the query
        System.out.println("SQL Query: " + sql.toString());
        System.out.println("Query Parameters: " + args);

        return jdbcTemplate.query(sql.toString(), args.toArray(), (rs, rowNum) -> {
            Test t = new Test();
            t.setTestId(rs.getInt("Test_ID"));
            t.setTeacherId(rs.getInt("Teacher_ID"));
            t.setClassId(rs.getInt("Class_ID"));
            t.setSubjectId(rs.getInt("Subject_ID"));
            t.setTestTitle(rs.getString("Test_title"));
            t.setDate(rs.getString("date"));
            t.setClassName(rs.getString("ClassName"));
            t.setSubjectName(rs.getString("SubjectName"));
            return t;
        });
    }

    private final RowMapper<Test> rowMapper = new RowMapper<>() {
        @Override
        public Test mapRow(ResultSet rs, int rowNum) throws SQLException {
            Test test = new Test();
            test.setTestId(rs.getInt("Test_ID"));
            test.setTeacherId(rs.getInt("Teacher_ID"));
            test.setSubjectId(rs.getInt("Subject_ID"));
            test.setClassId(rs.getInt("Class_ID"));
            test.setTestTitle(rs.getString("Test_title"));
            test.setDate(rs.getString("date"));

            String type = rs.getString("Test_Type");
            if (type != null) {
                test.setTestType(TestType.valueOf(type.toUpperCase()));
            }
            return test;
        }
    };

    // Fetch tests with class and subject names (for Manage Exams)
    public List<Test> getTestsForClassesAndTeacher(List<Integer> assignedClassIds, Integer teacherId, Integer classId, Integer subjectId) {
        StringBuilder sql = new StringBuilder(
            "SELECT t.Test_ID, t.Test_title, t.Teacher_ID, t.Class_ID, t.Subject_ID, t.date, " +
            "c.Year AS ClassName, s.Name AS SubjectName " +
            "FROM test t " +
            "JOIN class c ON t.Class_ID = c.Class_ID " +
            "JOIN subject s ON t.Subject_ID = s.Subject_ID " +
            "WHERE t.Class_ID IN (" + String.join(",", assignedClassIds.stream().map(String::valueOf).toArray(String[]::new)) + ")"
        );

        // Apply filters if classId or subjectId are provided
        if (classId != null) sql.append(" AND t.Class_ID = ").append(classId);
        if (subjectId != null) sql.append(" AND t.Subject_ID = ").append(subjectId);

        sql.append(" ORDER BY t.Test_ID DESC");

        return jdbcTemplate.query(sql.toString(), (rs, rowNum) -> {
            Test t = new Test();
            t.setTestId(rs.getInt("Test_ID"));
            t.setTeacherId(rs.getInt("Teacher_ID"));
            t.setClassId(rs.getInt("Class_ID"));
            t.setSubjectId(rs.getInt("Subject_ID"));
            t.setTestTitle(rs.getString("Test_title"));
            t.setDate(rs.getString("date"));
            t.setClassName(rs.getString("ClassName"));
            t.setSubjectName(rs.getString("SubjectName"));
            return t;
        });
    }

    public List<Test> getTestsForClassesAndTeacher(
            Set<Integer> classIds,
            Integer classIdFilter,
            Integer subjectIdFilter,
            Integer teacherId) {

        if (classIds == null || classIds.isEmpty()) {
            return List.of();
        }

        // Build IN (?, ?, ?)
        String placeholders = classIds.stream()
                .map(id -> "?")
                .collect(java.util.stream.Collectors.joining(","));

        StringBuilder sql = new StringBuilder(
                "SELECT t.Test_ID, t.Test_title, t.Teacher_ID, t.Class_ID, t.Subject_ID, t.date, " +
                "       c.Year AS ClassName, s.Name AS SubjectName " +
                "FROM test t " +
                "JOIN class c   ON t.Class_ID = c.Class_ID " +
                "JOIN subject s ON t.Subject_ID = s.Subject_ID " +
                "WHERE t.Class_ID IN (" + placeholders + ") " +
                "AND t.Teacher_ID = ? "  // Ensure the teacher ID matches the logged-in teacher's ID
        );

        // Args in order: first all classIds for the IN clause
        java.util.List<Object> args = new java.util.ArrayList<>(classIds);
        args.add(teacherId);  // Add the teacherId to the arguments

        // Optional filters
        if (classIdFilter != null) {
            sql.append("AND t.Class_ID = ? ");
            args.add(classIdFilter);
        }
        if (subjectIdFilter != null) {
            sql.append("AND t.Subject_ID = ? ");
            args.add(subjectIdFilter);
        }

        sql.append("ORDER BY t.Test_ID DESC");

        return jdbcTemplate.query(sql.toString(), args.toArray(), (rs, rowNum) -> {
            Test t = new Test();
            t.setTestId(rs.getInt("Test_ID"));
            t.setTeacherId(rs.getInt("Teacher_ID"));
            t.setClassId(rs.getInt("Class_ID"));
            t.setSubjectId(rs.getInt("Subject_ID"));
            t.setTestTitle(rs.getString("Test_title"));
            t.setDate(rs.getString("date"));
            t.setClassName(rs.getString("ClassName"));
            t.setSubjectName(rs.getString("SubjectName"));
            return t;
        });
    }


    // Find all tests
    public List<Test> findAll() {
        String sql = "SELECT * FROM test";
        return jdbcTemplate.query(sql, rowMapper);
    }

    // Find test by ID
    public Test findById(int testId) {
        String sql = "SELECT * FROM test WHERE Test_ID = ?";
        List<Test> results = jdbcTemplate.query(sql, rowMapper, testId);
        return results.isEmpty() ? null : results.get(0);
    }

    // Find all tests for a class
    public List<Test> findByClassId(int classId) {
        String sql = "SELECT * FROM test WHERE Class_ID = ?";
        return jdbcTemplate.query(sql, rowMapper, classId);
    }

    // Save new test and return generated Test_ID (Test_Type can be NULL here)
    public int save(Test test) {
        Map<String, Object> params = new HashMap<>();
        params.put("Teacher_ID", test.getTeacherId());
        params.put("Subject_ID", test.getSubjectId());
        params.put("Class_ID", test.getClassId());
        params.put("Test_title", test.getTestTitle());
        params.put("date", test.getDate());
        params.put("Test_Type", test.getTestType() != null ? test.getTestType().name() : null);

        Number key = insertTest.executeAndReturnKey(params); // SimpleJdbcInsert configured in ctor
        return key.intValue();
    }

    // Update test (e.g., set Test_Type later)
    public int update(Test test) {
        String sql = "UPDATE test SET Teacher_ID = ?, Subject_ID = ?, Class_ID = ?, Test_title = ?, date = ?, Test_Type = ? " +
                     "WHERE Test_ID = ?";
        return jdbcTemplate.update(sql,
                test.getTeacherId(),
                test.getSubjectId(),
                test.getClassId(),
                test.getTestTitle(),
                test.getDate(),
                test.getTestType() != null ? test.getTestType().name() : null,
                test.getTestId());
    }

    // Delete test
    public int delete(int testId) {
        String sql = "DELETE FROM test WHERE Test_ID = ?";
        return jdbcTemplate.update(sql, testId);
    }

    // Fetch tests with class and subject names (for Manage Exams)
    public List<Test> getTestsWithNames(Integer classId, Integer subjectId) {
        StringBuilder sql = new StringBuilder(
            "SELECT t.Test_ID, t.Test_title, t.Teacher_ID, t.Class_ID, t.Subject_ID, t.date, " +
            "c.Year AS ClassName, s.Name AS SubjectName " +
            "FROM test t " +
            "JOIN class c ON t.Class_ID = c.Class_ID " +
            "JOIN subject s ON t.Subject_ID = s.Subject_ID " +
            "WHERE 1=1 "
        );

        if (classId != null) sql.append("AND t.Class_ID = ").append(classId).append(" ");
        if (subjectId != null) sql.append("AND t.Subject_ID = ").append(subjectId).append(" ");

        sql.append("ORDER BY t.Test_ID DESC");

        return jdbcTemplate.query(sql.toString(), (rs, rowNum) -> {
            Test t = new Test();
            t.setTestId(rs.getInt("Test_ID"));
            t.setTeacherId(rs.getInt("Teacher_ID"));
            t.setClassId(rs.getInt("Class_ID"));
            t.setSubjectId(rs.getInt("Subject_ID"));
            t.setTestTitle(rs.getString("Test_title"));
            t.setDate(rs.getString("date"));
            t.setClassName(rs.getString("ClassName"));
            t.setSubjectName(rs.getString("SubjectName"));
            return t;
        });
    }
}
