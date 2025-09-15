package com.lms.dto; // or com.lms.dto if you prefer separating DTOs

public class TeachingAssignmentFull {
    private Integer assignmentId;
    private Integer teacherId;
    private String teacherName;
    private Integer classId;
    private String className;
    private Integer subjectId;
    private String subjectName;
    private String classYear;

    // + add these accessors
    public String getClassYear() { return classYear; }
    public void setClassYear(String classYear) { this.classYear = classYear; }

    // Getters and Setters
    public Integer getAssignmentId() { return assignmentId; }
    public void setAssignmentId(Integer assignmentId) { this.assignmentId = assignmentId; }

    public Integer getTeacherId() { return teacherId; }
    public void setTeacherId(Integer teacherId) { this.teacherId = teacherId; }

    public String getTeacherName() { return teacherName; }
    public void setTeacherName(String teacherName) { this.teacherName = teacherName; }

    public Integer getClassId() { return classId; }
    public void setClassId(Integer classId) { this.classId = classId; }

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    public Integer getSubjectId() { return subjectId; }
    public void setSubjectId(Integer subjectId) { this.subjectId = subjectId; }

    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }
}
