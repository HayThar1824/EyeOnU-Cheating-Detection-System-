package com.lms.dto;

import java.time.LocalDateTime;

public class EssayAnswerDTO {
    private int answerId;
    private int studentId;
    private String studentName;
    private int testId;
    private String testTitle;
    private String answerText;
    private int totalScore;

    public EssayAnswerDTO(int answerId, int studentId, String studentName,
                           int testId, String testTitle, String answerText,
                           LocalDateTime submissionTime, int totalScore) {
        this.answerId = answerId;
        this.studentId = studentId;
        this.studentName = studentName;
        this.testId = testId;
        this.testTitle = testTitle;
        this.answerText = answerText;
        this.totalScore = totalScore;
    }
    public EssayAnswerDTO() {}  // ? Add this

    // getters and setters
    public int getStudentId() {
        return studentId;
    }
	public void setStudentId(int studentId) {
		this.studentId = studentId;
	}
	public int getTestId() {
		return testId;
	}
	public void setTestId(int testId) {
		this.testId = testId;
	}
	public String getStudentName() {
		return studentName;
	}
	public void setStudentName(String studentName) {
		this.studentName = studentName;
	}
	public String getTestTitle() {
		return testTitle;
	}
	public void setTestTitle(String testTitle) {
		this.testTitle = testTitle;
	}
	public String getAnswerText() {
		return answerText;
	}
	public void setAnswerText(String answerText) {
		this.answerText = answerText;
	}
	public int getAnswerId() {
		return answerId;
	}
	public void setAnswerId(int answerId) {
		this.answerId = answerId;
	}
	public int getTotalScore() {
		return totalScore;
	}
	public void setTotalScore(int totalScore) {
		this.totalScore = totalScore;
	}
	
    // getters and setters
}
