package com.lms.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class ResultView {
    private String studentName;
    private String className;
    private String subjectName;
    private BigDecimal totalScore;
    private boolean cheated;
    private Integer classId;  // Ensure this field is present

    // --- new fields ---
    private String cheatReason;           // from test_submissions.cheat_reason
    private LocalDateTime submissionTime; // from test_submissions.submission_time
    private LocalDateTime terminatedAt;   // from test_submissions.terminated_at
    private Integer studentId;            // to query events
    private Integer testId;               // to query events

    // Getters and setters
    
    public String getStudentName() { return studentName; }
	public void setStudentName(String studentName) { this.studentName = studentName; }

    public Integer getClassId() { return classId; }
	public void setClassId(Integer classId) { this.classId = classId; }
	
    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }

    public BigDecimal getTotalScore() { return totalScore; }
    public void setTotalScore(BigDecimal totalScore) { this.totalScore = totalScore; }

    public boolean isCheated() { return cheated; }
    public void setCheated(boolean cheated) { this.cheated = cheated; }

    public String getCheatReason() { return cheatReason; }
    public void setCheatReason(String cheatReason) { this.cheatReason = cheatReason; }

    public LocalDateTime getSubmissionTime() { return submissionTime; }
    public void setSubmissionTime(LocalDateTime submissionTime) { this.submissionTime = submissionTime; }

    public LocalDateTime getTerminatedAt() { return terminatedAt; }
    public void setTerminatedAt(LocalDateTime terminatedAt) { this.terminatedAt = terminatedAt; }

    public Integer getStudentId() { return studentId; }
    public void setStudentId(Integer studentId) { this.studentId = studentId; }

    public Integer getTestId() { return testId; }
    public void setTestId(Integer testId) { this.testId = testId; }
}
