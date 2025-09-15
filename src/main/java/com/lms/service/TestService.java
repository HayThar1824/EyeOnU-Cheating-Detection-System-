package com.lms.service;

import com.lms.model.Test;
import com.lms.repository.TestRepository;
import com.lms.repository.TeachingAssignmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

//In TestService.java
@Service
public class TestService {

    @Autowired
    private TestRepository testRepository;

    @Autowired
    private TeachingAssignmentRepository teachingAssignmentRepository;

    @Autowired
    private JdbcTemplate jdbcTemplate; // Add JdbcTemplate as an autowired dependency

    // Save test and return generated testId
    public int createTest(Test test) {
        return testRepository.save(test);
    }

    // Find test by ID
    public Test findById(int testId) {
        return testRepository.findById(testId);
    }

    // Update an existing test (e.g., set Test_Type after creation)
    public void updateTest(Test test) {
        testRepository.update(test);
    }

    // Fetch tests for Manage Exams page (with optional filters)
    public List<Test> getTestsByTeacher(int teacherId, Integer classId, Integer subjectId) {
        // Fetch the distinct class IDs assigned to the teacher
        Set<Integer> assignedClassIds = teachingAssignmentRepository.findDistinctClassIdsByTeacher(teacherId);

        // If class IDs are provided in the filter, make sure to retain only those
        if (classId != null) {
            assignedClassIds.retainAll(Set.of(classId)); // Retain only the specific classId
        }

        // Fetch tests for the teacher's assigned classes (filtering by classId and subjectId if provided)
        return testRepository.getTestsForClassesAndTeacher((List<Integer>) assignedClassIds, teacherId, classId, subjectId);
    }

    // Helper method to fetch tests based on classes and teacher (with filters for class and subject)
    public List<Test> getTestsForClassesAndTeacher(
            List<Integer> classIds,
            Integer classIdFilter,
            Integer subjectIdFilter) {

        if (classIds == null || classIds.isEmpty()) {
            return List.of(); // No tests if there are no class IDs
        }

        // Build IN (?, ?, ?)
        String placeholders = classIds.stream()
                .map(id -> "?")
                .collect(java.util.stream.Collectors.joining(","));

        StringBuilder sql = new StringBuilder(
                "SELECT t.Test_ID, t.Test_title, t.Teacher_ID, t.Class_ID, t.Subject_ID, t.date, " +
                        "       c.Year AS ClassName, s.Name AS SubjectName " +
                        "FROM test t " +
                        "JOIN class c ON t.Class_ID = c.Class_ID " +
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

    // Delete a test
    public void dropTest(int testId) {
        testRepository.delete(testId);
    }
}
