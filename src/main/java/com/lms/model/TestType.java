package com.lms.model;

public enum TestType {
    MCQ,
    ESSAY;
    
    // Be forgiving about inputs coming from forms/DB
    public static TestType fromString(String raw) {
        if (raw == null) return null;
        String v = raw.trim().toUpperCase();
        return TestType.valueOf(v);
    }
}
