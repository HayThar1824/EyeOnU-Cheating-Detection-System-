package com.lms.controllers;

import com.lms.dto.EssayAnswerDTO;
import com.lms.model.TestSubmission;
import com.lms.repository.EssayAnswerRepository;
import com.lms.repository.TestSubmissionRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.List;

@Controller
@RequestMapping("/teacher") // Base path
public class TeacherMarkingController {

    private final EssayAnswerRepository essayAnswerRepository;
    private final TestSubmissionRepository testSubmissionRepository;

    public TeacherMarkingController(EssayAnswerRepository essayAnswerRepository,
                                    TestSubmissionRepository testSubmissionRepository) {
        this.essayAnswerRepository = essayAnswerRepository;
        this.testSubmissionRepository = testSubmissionRepository;
    }

    // ? Correct: Remove extra "teacher"
    @GetMapping("/paymark-list")
    public String showEssayAnswers(Model model) {
        List<EssayAnswerDTO> answers = essayAnswerRepository.findAllEssayAnswers();
        model.addAttribute("answers", answers);
        return "teacher/paymark-list"; 
    }


    @GetMapping("/paymark/{studentId}/{testId}")
    public String showMarkForm(@PathVariable int studentId, @PathVariable int testId, Model model) {
        EssayAnswerDTO answer = essayAnswerRepository.findByStudentAndTest(studentId, testId);
        model.addAttribute("answer", answer);

        boolean alreadyMarked = testSubmissionRepository.isMarked(studentId, testId); // ✅ use correct check
        model.addAttribute("alreadyMarked", alreadyMarked);

        return "teacher/paymark-form";
    }


    @PostMapping("/paymark/{studentId}/{testId}")
    public String saveMark(@PathVariable int studentId,
                           @PathVariable int testId,
                           @RequestParam BigDecimal marks,
                           Model model) {

        // ✅ fetch existing submission
        TestSubmission submission = testSubmissionRepository.findById(studentId, testId);

        if (submission == null) {
            model.addAttribute("error", "Submission not found.");
            return "redirect:/teacher/paymark-list";
        }

        // ✅ check if already marked
        if (Boolean.TRUE.equals(submission.getMarked())) {
            model.addAttribute("error", "This student has already been marked for this test.");
            return "redirect:/teacher/paymark-list";
        }

        // ✅ update marks
        submission.setTotalScore(marks);
        submission.setMarked(true); // mark as graded
        submission.setCheated(false); // or keep existing if you want
        submission.setSubmissionTime(submission.getSubmissionTime()); // keep old submission time

        testSubmissionRepository.update(submission);

        return "redirect:/teacher/paymark-list";
    }

}
