package com.lms.controllers;

import com.lms.model.ESSAYQuestion;
import com.lms.model.Test;
import com.lms.service.EssayQuestionService;
import com.lms.service.TestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/teacher")
public class EssayController {

    @Autowired
    private EssayQuestionService essayQuestionService;

    @Autowired
    private TestService testService;

    @GetMapping("/add-essay")
    public String showAddEssayForm(@RequestParam("testId") Integer testId, Model model) {
        Test test = testService.findById(testId);
        if (test == null) {
            return "redirect:/teacherDashboard";
        }

        model.addAttribute("essayQuestion", new ESSAYQuestion());
        model.addAttribute("testId", testId);
        model.addAttribute("subjectId", test.getSubjectId());

        return "teacher/add-essay"; // JSP page
    }

    @PostMapping("/save-essay")
    public String saveEssay(@ModelAttribute ESSAYQuestion essayQuestion,
                            @RequestParam("testId") Integer testId,
                            @RequestParam(value = "subjectId", required = false) Integer subjectId) {

        essayQuestion.setTestId(testId);
        if (subjectId != null) essayQuestion.setSubjectId(subjectId);

        essayQuestionService.saveEssay(essayQuestion);

        return "redirect:/teacherDashboard"; // after saving, go back to dashboard
    }
}
