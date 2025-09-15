package com.lms.service;

import com.lms.repository.TestSubmissionRepository;
import org.springframework.stereotype.Service;
import java.math.BigDecimal;

@Service
public class TeacherMarkingService {

    private final TestSubmissionRepository testSubmissionRepository;

    public TeacherMarkingService(TestSubmissionRepository testSubmissionRepository) {
        this.testSubmissionRepository = testSubmissionRepository;
    }

    /**
     * Assign marks to a student for an essay test
     */
    public void assignMarks(int studentId, int testId, BigDecimal marks) {
        testSubmissionRepository.saveFromEssayAnswer(studentId, testId, marks);
    }
}
