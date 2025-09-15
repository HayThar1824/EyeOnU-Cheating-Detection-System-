package com.lms.dto;

/** Derive facultyId from the 3rd digit from the right of the numeric Subject_ID. */
public final class SubjectIdFacultyUtil {
    private SubjectIdFacultyUtil() {}

    /** Example: 3103 -> (3103 / 100) % 10 -> 1 */
    public static Integer facultyFromSubjectId(Integer subjectId) {
        if (subjectId == null) return null;
        if (subjectId < 100) return null; // fewer than 3 digits
        return (subjectId / 100) % 10;
    }
}
