package com.lms.controllers;

import com.lms.model.Test;
import com.lms.model.ClassEntity;
import com.lms.model.Teacher;
import com.lms.model.TestType;
import com.lms.repository.ClassRepository;
import com.lms.repository.SubjectRepository;
import com.lms.repository.TeacherRepository;
import com.lms.service.TestService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;


import com.lms.model.Subject;

import com.lms.service.TeachingAssignmentService;
import com.lms.service.ClassService;
import com.lms.service.SubjectService;

import jakarta.servlet.http.HttpSession;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/teacher")
public class TestController {

    @Autowired
    private TestService testService;

    @Autowired
    private TeachingAssignmentService teachingAssignmentService;

    @Autowired
    private ClassService classService;

    @Autowired
    private SubjectService subjectService;

    // Show Create Test Page
    @GetMapping("/create-test")
    public String showCreateTestForm(HttpSession session, Model model) {

        Teacher teacher = (Teacher) session.getAttribute("loggedInUser");

        if (teacher == null) {
            return "redirect:/login";  // redirect to login page if teacher is not found
        }

        // Fetch the assigned class and subjects for the teacher
        Set<Integer> assignedClassIds = teachingAssignmentService.getAssignedClassIds(teacher.getTeacherId());
        List<Subject> assignedSubjects = teachingAssignmentService.getAssignedSubjectsByTeacher(teacher.getTeacherId());

        // Fetch class details (class names) for the assigned classes
        List<ClassEntity> assignedClasses = classService.getAllClasses().stream()
                .filter(c -> assignedClassIds.contains(c.getClassId()))
                .collect(Collectors.toList());

        // Pass assigned classes and subjects to the view
        model.addAttribute("currentTeacher", teacher);
        model.addAttribute("assignedClasses", assignedClasses);  // passing class details
        model.addAttribute("assignedSubjects", assignedSubjects); // passing subject details
        model.addAttribute("test", new Test());  // an empty test object for form binding
        return "teacher/create-test";  // the view that renders the test creation form
    }

    // Handle Create Test Submission
    @PostMapping("/create-test")
    public String createTest(@ModelAttribute Test test, HttpSession session, Model model) {
        try {
            Integer classId = test.getClassId();  // This should now be treated as an Integer

            if (classId == null || test.getSubjectId() == null || test.getTestTitle().isEmpty()) {
                model.addAttribute("error", "Please fill in all fields.");
                return "teacher/create-test";
            }

            // Create the test and get the generated test ID
            int generatedTestId = testService.createTest(test);

            // Redirect to the choose question type page with the testId
            return "redirect:/teacher/choose-question-type?testId=" + generatedTestId;

        } catch (Exception ex) {
            model.addAttribute("error", "Error creating test: " + ex.getMessage());
            return "teacher/create-test";
        }
    }

    // Question Type Selection Page
    @GetMapping("/choose-question-type")
    public String chooseQuestionType(@RequestParam("testId") Integer testId,
                                     Model model) {
        model.addAttribute("testId", testId);
        return "teacher/choose-question-type";
    }

    // Set test type (POST) then go to question entry page
    @PostMapping("/set-test-type")
    public String setTestType(@RequestParam("testId") Integer testId,
                              @RequestParam("testType") String testType,
                              Model model) {
        Test test = testService.findById(testId);
        if (test == null) {
            return "redirect:/teacher/create-test";
        }

        try {
            test.setTestType(TestType.fromString(testType));
        } catch (IllegalArgumentException ex) {
            // Unknown type → send back to choose page
            return "redirect:/teacher/choose-question-type?testId=" + testId;
        }
        testService.updateTest(test);

        switch (test.getTestType()) {
            case MCQ:
                return "redirect:/teacher/add-mcq?testId=" + testId;
            case ESSAY:
                return "redirect:/teacher/add-essay?testId=" + testId;
            default:
                return "redirect:/teacher/choose-question-type?testId=" + testId;
        }
    }
}
