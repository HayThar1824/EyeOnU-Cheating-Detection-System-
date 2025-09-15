package com.lms.controllers;


import com.lms.model.Subject;

import com.lms.model.Student;
import com.lms.model.ClassEntity;
import com.lms.model.Test;
import com.lms.model.TestSubmission;
import com.lms.repository.StudentRepository;
import com.lms.repository.SubjectRepository;
import com.lms.repository.ClassRepository;
import com.lms.repository.TeacherRepository;
import com.lms.repository.AdminRepository;
import com.lms.repository.FacultyRepository;
import com.lms.repository.TestRepository;
import com.lms.repository.TestSubmissionRepository;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.security.crypto.password.PasswordEncoder;

import jakarta.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/student")
public class StudentController {

    private final StudentRepository studentRepository;
    private final ClassRepository classRepository;
    private final SubjectRepository subjectRepository;
    private final TestRepository testRepository;
    private final TestSubmissionRepository testSubmissionRepository;
    private final PasswordEncoder passwordEncoder;

    public StudentController(StudentRepository studentRepository, ClassRepository classRepository,
                             SubjectRepository subjectRepository, TestRepository testRepository,
                             TestSubmissionRepository testSubmissionRepository, PasswordEncoder passwordEncoder) {
        this.studentRepository = studentRepository;
        this.classRepository = classRepository;
        this.subjectRepository = subjectRepository;
        this.testRepository = testRepository;
        this.testSubmissionRepository = testSubmissionRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // View all students
    @GetMapping("/viewStudent")
    public String viewStudent(Model model) {
        List<Student> students = studentRepository.getAllStudents();
        model.addAttribute("students", students);
        return "viewStudent";
    }
        
    @GetMapping("/studentViewAllResult")
    public String studentShowAllResult(HttpSession session, Model model) {
        // Get the currently logged-in student
        Student student = (Student) session.getAttribute("loggedInUser");
        if (student == null) {
            return "redirect:/login";
        }

        model.addAttribute("currentStudent", student);

        // Fetch class details for the student
        ClassEntity classEntity = classRepository.findById(student.getClassId());
        if (classEntity == null) {
            throw new RuntimeException("Class not found for ID: " + student.getClassId());
        }

        // Fetch the tests/exams for the student's class
        List<Test> exams = testRepository.findByClassId(classEntity.getClassId());
        model.addAttribute("exams", exams);

        // Fetch the test submissions for the student
        List<TestSubmission> results = testSubmissionRepository.findByStudentId(student.getStudentId());

        // Remove duplicates (if any) based on testId and studentId using HashSet
        Set<TestSubmission> uniqueResults = new HashSet<>(results); // This removes duplicates
        results.clear();
        results.addAll(uniqueResults);

        model.addAttribute("results", results);

        // Build subject map based on the exams
        Set<Integer> subjectIds = exams.stream()
                                       .map(Test::getSubjectId)
                                       .collect(Collectors.toSet());

        model.addAttribute("subjectMap", subjectIds.stream()
                .map(subjectRepository::findById)
                .collect(Collectors.toMap(Subject::getSubjectId, subject -> subject)));

        return "studentViewAllResult";  // View page for student results
    }

}
