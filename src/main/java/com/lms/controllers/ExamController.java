package com.lms.controllers;

import com.lms.model.AnswerSubmission;
import com.lms.model.ClassEntity;
import com.lms.model.ESSAYQuestion;
import com.lms.model.MCQQuestion;
import com.lms.model.Student;
import com.lms.model.Test;
import com.lms.model.TestSubmission;
import com.lms.model.TestType;
import com.lms.repository.AnswerSubmissionRepository;
import com.lms.repository.ClassRepository;
import com.lms.repository.ESSAYRepository;
import com.lms.repository.MCQRepository;
import com.lms.repository.ProctorRepository;
import com.lms.repository.StudentRepository;
import com.lms.repository.TestRepository;
import com.lms.repository.TestSubmissionRepository;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/exam")
public class ExamController {

    private final TestRepository testRepository;
    private final StudentRepository studentRepository;
    private final MCQRepository mcqRepository;
    private final ESSAYRepository essayRepository;
    private final TestSubmissionRepository submissionRepository;
    private final ClassRepository classRepository;
    private final AnswerSubmissionRepository ansSubmissionRepository;

    // Proctoring
    private final ProctorRepository proctorRepository;
    private final JdbcTemplate jdbc;

    @Value("${proctor.service.url:}")
    private String proctorUrl; // may be blank if not configured

    public ExamController(TestRepository testRepository,
                          StudentRepository studentRepository,
                          MCQRepository mcqRepository,
                          ESSAYRepository essayRepository,
                          TestSubmissionRepository submissionRepository,
                          ClassRepository classRepository,
                          AnswerSubmissionRepository ansSubmissionRepository,
                          ProctorRepository proctorRepository,
                          JdbcTemplate jdbc) {
        this.testRepository = testRepository;
        this.studentRepository = studentRepository;
        this.mcqRepository = mcqRepository;
        this.essayRepository = essayRepository;
        this.submissionRepository = submissionRepository;
        this.classRepository = classRepository;
        this.ansSubmissionRepository = ansSubmissionRepository;
        this.proctorRepository = proctorRepository;
        this.jdbc = jdbc;
    }

    /* =======================
       Proctoring helpers (JDBC)
       ======================= */

    private static class EventAgg {
        long tabHidden, fullscreenExit, blockedShortcut, windowBlur, pageUnload;
    }

    private EventAgg aggregateSignals(int testId, int studentId, long startMs, long endMs) {
        final String sql = """
            SELECT
              SUM(type='tab_hidden')        AS tab_hidden,
              SUM(type='fullscreen_exit')   AS fullscreen_exit,
              SUM(type='blocked_shortcut')  AS blocked_shortcut,
              SUM(type='window_blur')       AS window_blur,
              SUM(type='page_unload')       AS page_unload
            FROM exam_events
            WHERE exam_id=? AND user_id=?
              AND ts_server BETWEEN FROM_UNIXTIME(?/1000) AND FROM_UNIXTIME(?/1000)
            """;
        return jdbc.queryForObject(sql, (rs, rowNum) -> {
            EventAgg a = new EventAgg();
            a.tabHidden       = rs.getLong("tab_hidden");
            a.fullscreenExit  = rs.getLong("fullscreen_exit");
            a.blockedShortcut = rs.getLong("blocked_shortcut");
            a.windowBlur      = rs.getLong("window_blur");
            a.pageUnload      = rs.getLong("page_unload");
            return a;
        }, testId, studentId, startMs, endMs);
    }

    private long countRelevantEvents(int testId, int studentId, long startMs, long endMs) {
        final String sql = """
            SELECT COUNT(*) AS c
            FROM exam_events
            WHERE exam_id = ?
              AND user_id = ?
              AND type IN ('blocked_shortcut','tab_hidden','fullscreen_exit','window_blur')
              AND ts_server BETWEEN FROM_UNIXTIME(?/1000) AND FROM_UNIXTIME(?/1000)
            """;
        return jdbc.queryForObject(sql, Long.class, testId, studentId, startMs, endMs);
    }

    private double computeRisk(EventAgg a) {
        double s = 0;
        s += a.fullscreenExit  * 3.0;
        s += a.tabHidden       * 1.5;
        s += a.blockedShortcut * 1.0;
        s += a.windowBlur      * 0.5;
        s += a.pageUnload      * 0.5;
        if (a.tabHidden >= 5) s += 2.0;          // extra spike penalty
        return s;
    }

    private boolean suspectedCheat(double risk, EventAgg a) {
        return risk >= 7.0 || a.fullscreenExit >= 1 || a.tabHidden >= 8;
    }

    /* =======================
       Views
       ======================= */

 // ExamController.java
    @GetMapping("/examList")
    public String showStudentActivities(HttpSession session, Model model) {
        Student student = (Student) session.getAttribute("loggedInUser");
        if (student == null) {
            return "redirect:/login";
        }
        model.addAttribute("student", student);

        // Fetch exams for the student's class
        ClassEntity classEntity = classRepository.findById(student.getClassId());
        List<Test> exams = testRepository.findByClassId(classEntity.getClassId());

        // Check if the student has already taken the exam (by checking the test_submission table)
        List<Integer> takenTestIds = submissionRepository.findByStudentId(student.getStudentId()).stream()
            .map(TestSubmission::getTestId)
            .collect(Collectors.toList());

        model.addAttribute("exams", exams);
        model.addAttribute("takenTestIds", takenTestIds);  // Pass the list of taken test IDs

        return "examList";
    }

    // Start exam (MCQ or ESSAY)
    @GetMapping("/start/{testId}")
    public String startExam(@PathVariable Integer testId,
                            @RequestParam("studentId") Integer studentId,
                            Model model) {

        Student student = studentRepository.findById(studentId);
        if (student == null) { model.addAttribute("error", "Student not found"); return "error"; }

        Test test = testRepository.findById(testId);
        if (test == null) { model.addAttribute("error", "Test not found"); return "error"; }

        model.addAttribute("student", student);
        model.addAttribute("test", test);

        // Proctor client configuration for page
        model.addAttribute("proctorUrl", proctorUrl);             // may be empty if not configured
        model.addAttribute("sessionId", studentId + "-" + testId);
        model.addAttribute("startedAtServerMs", System.currentTimeMillis());

        if (test.getTestType() == TestType.MCQ) {
            List<MCQQuestion> questions = mcqRepository.findByTestId(testId);
            model.addAttribute("questions", questions);
            return "mcqExam";
        } else if (test.getTestType() == TestType.ESSAY) {
            List<ESSAYQuestion> questions = essayRepository.findByTestId(testId);
            model.addAttribute("questions", questions);
            return "essayExam";
        } else {
            model.addAttribute("error", "Unknown test type: " + test.getTestType());
            return "error";
        }
    }

    // Submit MCQ
    @PostMapping("/submit/{testId}")
    public String submitExam(@PathVariable Integer testId,
                             @RequestParam("studentId") Integer studentId,
                             @RequestParam("startedAtServerMs") Long startedAtServerMs,
                             HttpServletRequest request,
                             Model model) {

        Student student = studentRepository.findById(studentId);
        Test test = testRepository.findById(testId);
        List<MCQQuestion> questions = mcqRepository.findByTestId(testId);

        if (student == null || test == null || questions == null || questions.isEmpty()) {
            model.addAttribute("error", "Invalid data");
            return "error";
        }

        // Hard stop if proctor already terminated this session
        if (proctorRepository != null && proctorRepository.existsCheated(studentId, testId)) {
            model.addAttribute("studentId", studentId);
            model.addAttribute("testId", testId);
            return "examTerminated";
        }

        // grade
        int correct = 0;
        for (MCQQuestion q : questions) {
            String answer = request.getParameter("answer_" + q.getId());
            if (answer != null && answer.equalsIgnoreCase(q.getCorrectAnswer())) {
                correct++;
            }
        }

        double percent = ((double) correct / questions.size()) * 100.0;
        BigDecimal score = BigDecimal.valueOf(percent).setScale(2, RoundingMode.HALF_UP);

        // server-side cheat checks (JDBC event stream)
        long endMs = System.currentTimeMillis();
        long eventCount = 0;
        boolean cheated = false;
        double risk = 0.0;
        EventAgg agg = new EventAgg(); // default zeros

        try {
            eventCount = countRelevantEvents(testId, studentId, startedAtServerMs, endMs);
            agg = aggregateSignals(testId, studentId, startedAtServerMs, endMs);
            risk = computeRisk(agg);

            boolean simpleRule = eventCount > 0;                 // any relevant events
            boolean riskRule   = suspectedCheat(risk, agg);       // weighted risk + thresholds
            cheated = simpleRule || riskRule;
        } catch (Exception e) {
            // If exam_events not present or JDBC not configured, keep cheated=false but log server-side
            System.err.println("Cheat-check skipped: " + e.getMessage());
        }

        // Persist submission
        TestSubmission submission = new TestSubmission();
        submission.setStudentId(studentId);
        submission.setTestId(testId);
        submission.setSubmissionTime(LocalDateTime.now());
        submission.setTotalScore(score);
        submission.setMarked(true);
        submission.setCheated(cheated);
        submissionRepository.save(submission);

        // View model
        model.addAttribute("student", student);
        model.addAttribute("test", test);
        model.addAttribute("scoreCorrect", correct);
        model.addAttribute("scorePercent", score);
        model.addAttribute("totalQuestions", questions.size());
        model.addAttribute("suspectedCheat", cheated);
        model.addAttribute("eventCount", eventCount);
        model.addAttribute("riskScore", risk);
        model.addAttribute("signals", agg);

        return "examResult";
    }

    // Exam - Essay
    @PostMapping("/essaysubmit/{testId}")
    public String submitEssayExam(@PathVariable Integer testId,
                                  @RequestParam("studentId") Integer studentId,
                                  @RequestParam("startedAtServerMs") Long startedAtServerMs,
                                  HttpServletRequest request,
                                  Model model) {

        Student student = studentRepository.findById(studentId);
        Test test = testRepository.findById(testId);
        List<ESSAYQuestion> questions = essayRepository.findByTestId(testId);

        if (student == null || test == null || questions == null || questions.isEmpty()) {
            model.addAttribute("error", "Invalid data");
            return "error";
        }

        // ===== 1) Gather client-side termination flags from hidden inputs =====
        boolean clientTerminated = "true".equalsIgnoreCase(request.getParameter("terminated"));
        String clientReason = request.getParameter("cheat_reason");
        String clientTerminatedAtIso = request.getParameter("terminated_at");
        LocalDateTime clientTerminatedAt = null;
        try {
            if (clientTerminatedAtIso != null && !clientTerminatedAtIso.isBlank()) {
                clientTerminatedAt = LocalDateTime.parse(clientTerminatedAtIso.replace("Z","")); // if ISO Z, strip for LocalDateTime
            }
        } catch (Exception ignore) { /* keep null */ }

        // ===== 2) External proctor repository – hard stop (like MCQ) =====
        boolean repoCheated = false;
        String repoReason = null;
        LocalDateTime repoTerminatedAt = null;
        try {
            if (proctorRepository != null && proctorRepository.existsCheated(studentId, testId)) {
                repoCheated = true;
                // If your repo can fetch reason/time, use it:
                // repoReason = proctorRepository.getLatestReason(studentId, testId);
                // repoTerminatedAt = proctorRepository.getLatestTerminatedAt(studentId, testId);
            }
        } catch (Exception e) {
            System.err.println("Proctor repo check failed: " + e.getMessage());
        }

        // ===== 3) Server-side detection based on exam_events window =====
        boolean serverCheated = false;
        String serverReason = null;
        LocalDateTime now = LocalDateTime.now();
        long endMs = System.currentTimeMillis();

        try {
            long eventCount = countRelevantEvents(testId, studentId, startedAtServerMs, endMs);
            EventAgg agg = aggregateSignals(testId, studentId, startedAtServerMs, endMs);
            double risk = computeRisk(agg);
            if (eventCount > 0 || suspectedCheat(risk, agg)) {
                serverCheated = true;
                serverReason = "Events=" + eventCount + ", Risk=" + risk;
            }
        } catch (Exception e) {
            System.err.println("Cheat detection (server) failed: " + e.getMessage());
        }

        // ===== 4) Merge all sources into final decision =====
        boolean cheated = clientTerminated || repoCheated || serverCheated;

        // pick the best reason (prefer client -> repo -> server)
        String cheatReason = null;
        if (clientReason != null && !clientReason.isBlank()) cheatReason = clientReason;
        else if (repoReason != null && !repoReason.isBlank()) cheatReason = repoReason;
        else if (serverReason != null && !serverReason.isBlank()) cheatReason = serverReason;

        // pick terminatedAt (prefer client -> repo -> now if cheated and none provided)
        LocalDateTime terminatedAt = clientTerminatedAt != null ? clientTerminatedAt
                                      : (repoTerminatedAt != null ? repoTerminatedAt
                                      : (cheated ? now : null));

        // ===== 5) Save answers into student_answer (always) with cheat flags =====
        for (ESSAYQuestion q : questions) {
            String answer = request.getParameter("answers[" + q.getId() + "]");
            if (answer != null && !answer.isBlank()) {
                AnswerSubmission ans = new AnswerSubmission();
                ans.setStudentId(studentId);
                ans.setTestId(testId);
                ans.setQuestionId(q.getId());
                ans.setAnswer(answer);

                ansSubmissionRepository.save(ans); // <-- make sure your repo INSERT includes these 3 cols
            }
        }

        // ===== 6) Save into test_submission (always) =====
        // This block ensures TestSubmission is always saved, whether cheated or not
        TestSubmission submission = new TestSubmission();
        submission.setStudentId(studentId);
        submission.setTestId(testId);
        submission.setSubmissionTime(now);
        submission.setTotalScore(BigDecimal.ZERO); // essay graded later, update later if needed
        submission.setCheated(cheated);
        submission.setCheatReason(cheatReason);
        submission.setTerminatedAt(terminatedAt);
        submission.setMarked(false);
        submissionRepository.save(submission); // Save the TestSubmission record

        // ===== 7) View routing =====
        model.addAttribute("student", student);
        model.addAttribute("test", test);
        model.addAttribute("suspectedCheat", cheated);
        model.addAttribute("cheatReason", cheatReason);
        model.addAttribute("terminatedAt", terminatedAt);

        // Exactly like MCQ: show termination page if this attempt was terminated/cheated
        if (cheated) {
            return "examTerminated";   // same page you use for MCQ
        } else {
            return "essayResult";   // simple "answers saved, pending teacher grading" page
        }
    }

}
