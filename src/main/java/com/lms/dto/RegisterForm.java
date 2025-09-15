package com.lms.dto;

import jakarta.validation.constraints.*;

public class RegisterForm {

    @NotBlank
    private String name;

    @NotBlank
    private String email;

    @NotBlank @Size(min = 6, max = 64)
    private String password;

    // Optional student-specific field
    private Integer classId;

    // Optional teacher-specific field
    private Integer facultyId;

    // Role: "student", "teacher", or "admin"
    @NotBlank
    private String role;
    
    private String photoTemp;
    private String photoPath;

    // Getters & setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public Integer getClassId() { return classId; }
    public void setClassId(Integer classId) { this.classId = classId; }

    public Integer getFacultyId() { return facultyId; }
    public void setFacultyId(Integer facultyId) { this.facultyId = facultyId; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
	
    public String getPhotoTemp() { return photoTemp; }
	public void setPhotoTemp(String photoTemp) { this.photoTemp = photoTemp; }
	
	public String getPhotoPath() { return photoPath; }
	public void setPhotoPath(String photoPath) { this.photoPath = photoPath; }
	
    

}
