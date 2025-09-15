package com.lms.dto;

import jakarta.validation.constraints.*;

public class LoginForm {

    @Email 
    @NotBlank
    private String email;

    @NotBlank
    private String password;

    @NotBlank
    private String role;  // <-- NEW: admin / teacher / student

    // Getters & Setters
    public String getEmail() { 
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }

    public String getPassword() { 
        return password; 
    }
    public void setPassword(String password) { 
        this.password = password; 
    }

    public String getRole() { 
        return role; 
    }
    public void setRole(String role) { 
        this.role = role; 
    }
}
