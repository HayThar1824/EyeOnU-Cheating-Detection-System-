package com.lms.model;

import java.time.LocalDateTime;

public class ExamEventDto {
    private Integer id;
    private Integer examId;
    private Integer userId;
    private String type;
    private Long tsClientMs;
    private LocalDateTime tsServer;
    private String userAgent;
    private String ip;
    private String extraJson;
	public Integer getId() {
		return id;
	}
	public void setId(Integer id) {
		this.id = id;
	}
	public Integer getExamId() {
		return examId;
	}
	public void setExamId(Integer examId) {
		this.examId = examId;
	}
	public Integer getUserId() {
		return userId;
	}
	public void setUserId(Integer userId) {
		this.userId = userId;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public Long getTsClientMs() {
		return tsClientMs;
	}
	public void setTsClientMs(Long tsClientMs) {
		this.tsClientMs = tsClientMs;
	}
	public LocalDateTime getTsServer() {
		return tsServer;
	}
	public void setTsServer(LocalDateTime tsServer) {
		this.tsServer = tsServer;
	}
	public String getUserAgent() {
		return userAgent;
	}
	public void setUserAgent(String userAgent) {
		this.userAgent = userAgent;
	}
	public String getIp() {
		return ip;
	}
	public void setIp(String ip) {
		this.ip = ip;
	}
	public String getExtraJson() {
		return extraJson;
	}
	public void setExtraJson(String extraJson) {
		this.extraJson = extraJson;
	}

    // Getters and setters...
    
    
}
