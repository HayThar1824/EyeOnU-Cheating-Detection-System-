package com.lms.model;

public class ClassEntity {
    private int classId;
    private String year;
    private String sectionOrMajor;

    public int getClassId() {
        return classId;
    }
    public void setClassId(int classId) {
        this.classId = classId;
    }
    public String getYear() {
        return year;
    }
    public void setYear(String year) {
        this.year = year;
    }
    public String getSectionOrMajor() {
        return sectionOrMajor;
    }
    public void setSectionOrMajor(String sectionOrMajor) {
        this.sectionOrMajor = sectionOrMajor;
    }
}
