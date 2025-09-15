package com.lms.service;

import com.lms.model.ResultView;
import com.lms.model.ClassRoom;
import com.lms.model.Subject;
import com.lms.model.ExamEventDto;
import com.lms.repository.ResultRepository;
import com.lms.repository.ExamEventRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ResultService {

    private final ResultRepository resultRepository;
    private final ExamEventRepository examEventRepository;

    // Constructor injection (recommended)
    public ResultService(ResultRepository resultRepository,
                         ExamEventRepository examEventRepository) {
        this.resultRepository = resultRepository;
        this.examEventRepository = examEventRepository;
    }

    // =========================
    // Results + filters
    // =========================
    public List<ResultView> getResults(Integer classId, Integer subjectId) {
        return resultRepository.findResults(classId, subjectId);
    }

    public List<ClassRoom> getAllClasses() {
        return resultRepository.findAllClasses();
    }

    public List<Subject> getAllSubjects() {
        return resultRepository.findAllSubjects();
    }

    // =========================
    // Exam Events (new)
    // =========================
    public List<ExamEventDto> getEvents(Integer testId, Integer studentId) {
        return examEventRepository.findByTestAndStudent(testId, studentId);
    }
}
