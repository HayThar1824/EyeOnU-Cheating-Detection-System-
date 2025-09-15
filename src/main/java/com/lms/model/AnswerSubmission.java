package com.lms.model;

import java.time.LocalDateTime;

public class AnswerSubmission {
    private int answerId;
    private Integer studentId;
    private Integer testId;
    private Integer questionId;
    private String answer;
    private Boolean cheated;
    private String cheatReason;
    private LocalDateTime terminatedAt;

    // getters & setters
    

    
    public AnswerSubmission() {}

	public int getAnswerId() {
		return answerId;
	}

	public void setAnswerId(int answerId) {
		this.answerId = answerId;
	}

	public Integer getStudentId() {
		return studentId;
	}

	public void setStudentId(Integer studentId) {
		this.studentId = studentId;
	}

	public Integer getTestId() {
		return testId;
	}

	public void setTestId(Integer testId) {
		this.testId = testId;
	}

	public Integer getQuestionId() {
		return questionId;
	}

	public void setQuestionId(Integer questionId) {
		this.questionId = questionId;
	}

	public String getAnswer() {
		return answer;
	}

	public void setAnswer(String answer) {
		this.answer = answer;
	}

	public Boolean getCheated() {
		return cheated;
	}

	public void setCheated(Boolean cheated) {
		this.cheated = cheated;
	}

	public String getCheatReason() {
		return cheatReason;
	}

	public void setCheatReason(String cheatReason) {
		this.cheatReason = cheatReason;
	}

	public LocalDateTime getTerminatedAt() {
		return terminatedAt;
	}

	public void setTerminatedAt(LocalDateTime terminatedAt) {
		this.terminatedAt = terminatedAt;
	}
    
    
	
}
