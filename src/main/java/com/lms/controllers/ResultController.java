package com.lms.controllers;

import com.lms.service.ResultService;

import com.lms.model.ResultView;
import com.lms.model.ClassRoom;
import com.lms.model.Subject;
import com.lms.model.ExamEventDto;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequestMapping("/teacher")
public class ResultController {

    @Autowired
    private ResultService resultService;

    // =========================
    // View Results (with filters)
    // =========================
    @GetMapping("/view-results")
    public String viewResults(@RequestParam(value = "classId", required = false) Integer classId,
                              @RequestParam(value = "subjectId", required = false) Integer subjectId,
                              Model model) {

        List<ResultView> results = resultService.getResults(classId, subjectId);
        List<ClassRoom> classes = resultService.getAllClasses();
        List<Subject> subjects = resultService.getAllSubjects();

        model.addAttribute("results", results);
        model.addAttribute("classes", classes);
        model.addAttribute("subjects", subjects);
        model.addAttribute("selectedClassId", classId);
        model.addAttribute("selectedSubjectId", subjectId);

        return "teacher/view-results"; // JSP file under /WEB-INF/jsp/teacher/view-results.jsp
    }

    // =========================
    // View Exam Events for one student/test
    // =========================
    @GetMapping("/view-events")
    public String viewEvents(@RequestParam("testId") Integer testId,
                             @RequestParam("studentId") Integer studentId,
                             Model model) {

        List<ExamEventDto> events = resultService.getEvents(testId, studentId);

        model.addAttribute("events", events);
        model.addAttribute("testId", testId);
        model.addAttribute("studentId", studentId);

        return "teacher/exam-events"; // new JSP to display event logs
    }
}
