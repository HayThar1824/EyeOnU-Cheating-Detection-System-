package com.lms.controllers;

import com.lms.model.MCQQuestion;
import com.lms.model.Test;
import com.lms.repository.McqQuestionRepository;
import com.lms.service.TestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/teacher")
public class McqController {

    @Autowired
    private McqQuestionRepository mcqQuestionRepository;

    @Autowired
    private TestService testService;

    // Show Add MCQ Form
    @GetMapping("/add-mcq")
    public String showAddMcqForm(@RequestParam("testId") Integer testId,
                                 @RequestParam(value = "count", defaultValue = "1") Integer count,
                                 Model model) {

        // Fetch the Test object
        Test test = testService.findById(testId);

        if (test == null) {
            return "redirect:/teacher/dashboard"; // fallback if test not found
        }

        // If count > 10, redirect to completion page
        if (count > 10) {
            return "redirect:/teacher/questions-complete?testId=" + testId;
        }

        model.addAttribute("mcqQuestion", new MCQQuestion());
        model.addAttribute("testId", testId);

        // Use nullable subjectId
        Integer subjectId = test.getSubjectId();
        model.addAttribute("subjectId", subjectId); // can be null

        model.addAttribute("count", count);

        return "teacher/add-mcq";
    }

    // Save MCQ Question
    @PostMapping("/save-mcq")
    public String saveMcq(@ModelAttribute MCQQuestion mcqQuestion,
                          @RequestParam("testId") Integer testId,
                          @RequestParam(value = "subjectId", required = false) Integer subjectId,
                          @RequestParam("count") Integer count) {

        mcqQuestion.setTestId(testId);

        if (subjectId != null) {
            mcqQuestion.setSubjectId(subjectId);
        }

        mcqQuestionRepository.save(mcqQuestion);

        int nextCount = count + 1;

        if (nextCount > 10) {
            return "redirect:/teacherDashboard";
        }

        return "redirect:/teacher/add-mcq?testId=" + testId + "&count=" + nextCount;
    }
}
