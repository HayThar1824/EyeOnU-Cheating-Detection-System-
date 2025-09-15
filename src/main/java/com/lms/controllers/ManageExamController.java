package com.lms.controllers;

import com.lms.model.Subject;
import com.lms.model.Teacher;
import com.lms.model.Test;
import com.lms.repository.TestRepository;  // Import the TestRepository
import com.lms.service.TestService;
import com.lms.service.ClassService;
import com.lms.service.SubjectService;
import com.lms.service.TeachingAssignmentService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Set;

@Controller
@RequestMapping("/teacher")
public class ManageExamController {

    @Autowired
    private TestService testService;

    @Autowired
    private TestRepository testRepository;  // Autowire the TestRepository

    @Autowired
    private ClassService classService;

    @Autowired
    private SubjectService subjectService;

    @Autowired
    private TeachingAssignmentService teachingAssignmentService;

    // Show all tests with filter
    @GetMapping("/manage-exams")
    public String manageExams(@RequestParam(value="classId", required=false) Integer classId,
                              @RequestParam(value="subjectId", required=false) Integer subjectId,
                              HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("loggedInUser");
        if (teacher == null) {
            return "redirect:/login";
        }

        // Get classes and subjects assigned to the teacher
        Set<Integer> assignedClassIds = teachingAssignmentService.getAssignedClassIds(teacher.getTeacherId());
        List<Subject> assignedSubjects = teachingAssignmentService.getAssignedSubjectsByTeacher(teacher.getTeacherId());

        // Debugging: Print teacher ID and assigned subjects
        System.out.println("Teacher ID: " + teacher.getTeacherId());
        System.out.println("Assigned Subjects: " + assignedSubjects);
        System.out.println("Assigned Class IDs: " + assignedClassIds);

        // Fetching tests by teacher ID using the repository
        List<Test> exams = testRepository.getTestsForClassesAndTeacher(
                assignedClassIds, classId, subjectId, teacher.getTeacherId()  // Pass teacher ID
        );

        // Debugging: Print exams fetched based on the filters
        System.out.println("Exams after filtering: " + exams);

        // Pass the necessary data to the model
        model.addAttribute("assignedClassIds", assignedClassIds);
        model.addAttribute("assignedSubjects", assignedSubjects);  // Use the assigned subjects only
        model.addAttribute("tests", exams);
        model.addAttribute("classes", classService.getAllClasses());  // All classes
        model.addAttribute("selectedClassId", classId);

        return "teacher/manage-exams"; 
    }


    // Delete a test
    @GetMapping("/drop-exam")
    public String dropExam(@RequestParam("testId") Integer testId) {
        testService.dropTest(testId);
        return "redirect:/teacher/manage-exams";
    }
}
