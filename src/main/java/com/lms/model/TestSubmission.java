package com.lms.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class TestSubmission {
    private Integer studentId;
    private Integer testId;
    private LocalDateTime submissionTime;
    private BigDecimal totalScore;
    private Boolean cheated;
    private Boolean marked;

    // NEW FIELDS
    private String cheatReason;
    private LocalDateTime terminatedAt;

    public TestSubmission() {}

    public Integer getStudentId() { return studentId; }
    public void setStudentId(Integer studentId) { this.studentId = studentId; }

    public Integer getTestId() { return testId; }
    public void setTestId(Integer testId) { this.testId = testId; }

    public LocalDateTime getSubmissionTime() { return submissionTime; }
    public void setSubmissionTime(LocalDateTime submissionTime) { this.submissionTime = submissionTime; }

    public BigDecimal getTotalScore() { return totalScore; }
    public void setTotalScore(BigDecimal totalScore) { this.totalScore = totalScore; }

    public Boolean getCheated() { return cheated; }
    public void setCheated(Boolean cheated) { this.cheated = cheated; }

    public Boolean getMarked() { return marked; }
    public void setMarked(Boolean marked) { this.marked = marked; }

    // === NEW GETTERS + SETTERS ===
    public String getCheatReason() { return cheatReason; }
    public void setCheatReason(String cheatReason) { this.cheatReason = cheatReason; }

    public LocalDateTime getTerminatedAt() { return terminatedAt; }
    public void setTerminatedAt(LocalDateTime terminatedAt) { this.terminatedAt = terminatedAt; }
}
