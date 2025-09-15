package com.lms.repository;

import com.lms.dto.TeachingAssignmentFull;
import com.lms.model.TeachingAssignment;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.LinkedHashSet;

@Repository
public class TeachingAssignmentRepository {

    private final JdbcTemplate jdbcTemplate;

    public TeachingAssignmentRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Save a new teaching assignment
    public void save(TeachingAssignment ta) {
        String sql = "INSERT INTO teaching_assignment (Teacher_ID, Subject_ID, Class_ID) VALUES (?, ?, ?)";
        jdbcTemplate.update(sql, ta.getTeacherId(), ta.getSubjectId(), ta.getClassId());
    }

    // Find all teaching assignments
    public List<TeachingAssignment> findAll() {
        String sql = "SELECT * FROM teaching_assignment";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            TeachingAssignment t = new TeachingAssignment();
            t.setAssignmentId(rs.getInt("ID"));
            t.setTeacherId(rs.getInt("Teacher_ID"));
            t.setSubjectId(rs.getInt("Subject_ID"));
            t.setClassId(rs.getInt("Class_ID"));
            return t;
        });
    }

    public List<TeachingAssignmentFull> findAllWithDetails() {
        String sql = """
            SELECT
                ta.ID AS assignmentId,
                CAST(t.Teacher_ID AS SIGNED) AS teacherId_num,
                t.Name AS teacherName,
                CAST(c.Class_ID   AS SIGNED) AS classId_num,
                c.Section_or_Major AS sectionOrMajor,
                CAST(s.Subject_ID AS SIGNED) AS subjectId_num,
                s.Name AS subjectName,
                c.`Year` AS classYear
            FROM teaching_assignment ta
            JOIN teacher t   ON ta.Teacher_ID = t.Teacher_ID
            JOIN `class` c   ON ta.Class_ID   = c.Class_ID
            LEFT JOIN subject s ON ta.Subject_ID = s.Subject_ID
            """;

        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            TeachingAssignmentFull taf = new TeachingAssignmentFull();
            taf.setAssignmentId(rs.getInt("assignmentId"));
            taf.setTeacherId(rs.getInt("teacherId_num"));
            taf.setClassId(rs.getInt("classId_num"));
            taf.setSubjectId(rs.getInt("subjectId_num"));

            taf.setTeacherName(rs.getString("teacherName"));
            taf.setClassName(rs.getString("sectionOrMajor")); // stays just the class/section label
            taf.setSubjectName(rs.getString("subjectName"));
            taf.setClassYear(rs.getString("classYear"));      // <-- separate year
            return taf;
        });
    }


    // Delete assignment by ID
    public void deleteById(int id) {
        String sql = "DELETE FROM teaching_assignment WHERE ID=?";
        jdbcTemplate.update(sql, id);
    }

    // Count how many classes each teacher currently has
    public Map<Integer, Integer> countClassesPerTeacher() {
        String sql = "SELECT Teacher_ID, COUNT(*) AS class_count FROM teaching_assignment GROUP BY Teacher_ID";
        List<Map<String, Object>> rows = jdbcTemplate.queryForList(sql);
        Map<Integer, Integer> map = new HashMap<>();
        for (Map<String, Object> row : rows) {
            Number cnt = (Number) row.get("class_count");
            map.put((Integer) row.get("Teacher_ID"), cnt == null ? 0 : cnt.intValue());
        }
        return map;
    }

    // Check if teacher can take more classes (max 4)
    public boolean canAssignMoreClasses(int teacherId) {
        Map<Integer, Integer> counts = countClassesPerTeacher();
        int current = counts.getOrDefault(teacherId, 0);
        return current < 4;
    }

    public boolean existsByTeacherIdAndClassId(Integer teacherId, Integer classId) {
        String sql = "SELECT COUNT(*) FROM teaching_assignment WHERE Teacher_ID = ? AND Class_ID = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, teacherId, classId);
        return count != null && count > 0;
    }

    // ============================
    //      ADDED METHODS
    // ============================

    /** Count DISTINCT classes already assigned to this teacher (for the 4-class cap). */
    public int countDistinctClassesForTeacher(Integer teacherId) {
        String sql = "SELECT COUNT(DISTINCT Class_ID) FROM teaching_assignment WHERE Teacher_ID = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, teacherId);
        return count == null ? 0 : count;
    }

    /** Get the set of DISTINCT Class_ID already assigned to this teacher. */
    public Set<Integer> findDistinctClassIdsByTeacher(Integer teacherId) {
        String sql = "SELECT DISTINCT Class_ID FROM teaching_assignment WHERE Teacher_ID = ?";
        List<Integer> ids = jdbcTemplate.query(sql, (rs, rn) -> rs.getInt(1), teacherId);
        return new LinkedHashSet<>(ids);
    }
    
    public boolean existsByClassIdAndSubjectId(Integer classId, Integer subjectId) {
        String sql = "SELECT COUNT(*) FROM teaching_assignment WHERE Class_ID = ? AND Subject_ID = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, classId, subjectId);
        return count != null && count > 0;
    }
    
    public List<Integer> findDistinctSubjectIdsByTeacher(int teacherId) {
        String sql = "SELECT DISTINCT Subject_ID FROM teaching_assignment WHERE Teacher_ID = ?";
        List<Integer> subjectIds = jdbcTemplate.queryForList(sql, Integer.class, teacherId);
        System.out.println("Fetched Subject IDs from Repository: " + subjectIds); // Debugging line
        return subjectIds;
    }



}
