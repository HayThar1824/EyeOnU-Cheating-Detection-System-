package com.lms.controllers;

import com.lms.dto.LoginForm;
import com.lms.dto.RegisterForm;
import com.lms.dto.TeachingAssignmentFull;
import com.lms.model.Student;
import com.lms.model.Teacher;
import com.lms.model.TeachingAssignment;
import com.lms.model.Admin;
import com.lms.model.ClassEntity;
import com.lms.model.FacultyEntity;
import com.lms.model.Test;
import com.lms.model.Subject;
import com.lms.repository.StudentRepository;
import com.lms.repository.ClassRepository;
import com.lms.repository.TeacherRepository;
import com.lms.repository.TeachingAssignmentRepository;
import com.lms.repository.AdminRepository;
import com.lms.repository.FacultyRepository;
import com.lms.repository.TestRepository;
import com.lms.repository.SubjectRepository;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

import java.io.File;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.ArrayList;

@Controller
public class LoginLogoutController {

    private final StudentRepository studentRepository;
    private final ClassRepository classRepository;
    private final TeacherRepository teacherRepository;
    private final TeachingAssignmentRepository teachingAssignmentRepository;
    private final AdminRepository adminRepository;
    private final FacultyRepository facultyRepository;
    private final TestRepository testRepository;
    private final SubjectRepository subjectRepository;
    private final PasswordEncoder passwordEncoder;

    public LoginLogoutController(StudentRepository studentRepository, ClassRepository classRepository,
                             TeacherRepository teacherRepository, TeachingAssignmentRepository teachingAssignmentRepository, AdminRepository adminRepository,
                             FacultyRepository facultyRepository, TestRepository testRepository, SubjectRepository subjectRepository,
                             PasswordEncoder passwordEncoder) {
        this.studentRepository = studentRepository;
        this.classRepository = classRepository;
        this.teacherRepository = teacherRepository;
        this.teachingAssignmentRepository = teachingAssignmentRepository;
        this.adminRepository = adminRepository;
        this.facultyRepository = facultyRepository;
        this.testRepository = testRepository;
        this.subjectRepository = subjectRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // ========== Utilities ==========
    private Integer facultyFromSubjectId(Integer subjectId) {
        if (subjectId == null || subjectId < 100) return null;
        return (subjectId / 100) % 10;
    }

    private int countDistinctClassesForTeacher(Integer teacherId) {
        // Requires a repo method. Ensure these exist in TeachingAssignmentRepository:
        // int countDistinctClassesForTeacher(Integer teacherId);
        return teachingAssignmentRepository.countDistinctClassesForTeacher(teacherId);
    }

    // ========== Students List ==========
    @GetMapping("/viewStudent")
    public String viewStudent(Model model) {
        List<Student> students = studentRepository.getAllStudents();
        model.addAttribute("students", students);
        List<Teacher> teachers = teacherRepository.getAllTeachers();
        model.addAttribute("teachers", teachers);
        return "viewStudent";
    }

    // ========== Register ==========
    @GetMapping("/register/{role}")
    public String showRegisterForm(@PathVariable String role, Model model) {
        model.addAttribute("registerForm", new RegisterForm());
        model.addAttribute("role", role);
        try {
            if ("student".equalsIgnoreCase(role)) {
                List<ClassEntity> classes = classRepository.getAllClasses();
                model.addAttribute("classes", classes != null ? classes : List.of());
            } else if ("teacher".equalsIgnoreCase(role)) {
                List<FacultyEntity> faculties = facultyRepository.getAllFaculties();
                model.addAttribute("faculties", faculties != null ? faculties : List.of());
            }
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Could not load data: " + e.getMessage());
            model.addAttribute("classes", List.of());
            model.addAttribute("faculties", List.of());
        }
        return "studentRegistration";
    }

    @PostMapping("/register/{role}")
    public String processRegister(@ModelAttribute RegisterForm form,
                                  @RequestParam(value = "photo", required = false) org.springframework.web.multipart.MultipartFile photo,
                                  @PathVariable String role,
                                  Model model) {
        try {
            if (photo != null && !photo.isEmpty()) {
                byte[] bytes = photo.getBytes();
                String photoTemp = "data:" + photo.getContentType() + ";base64," + Base64.getEncoder().encodeToString(bytes);
                form.setPhotoTemp(photoTemp);
                model.addAttribute("photoTemp", photoTemp);

                String extension = "";
                String originalFileName = photo.getOriginalFilename();
                if (originalFileName != null && originalFileName.contains(".")) {
                    extension = originalFileName.substring(originalFileName.lastIndexOf("."));
                }

                String tempDirPath = "C:/lms-uploads/temp";
                File tempDir = new File(tempDirPath);
                if (!tempDir.exists()) tempDir.mkdirs();

                File tempFile = new File(tempDir, UUID.randomUUID() + extension);
                photo.transferTo(tempFile);
                form.setPhotoPath("/temp/" + tempFile.getName());
            }

            String email = form.getEmail() != null ? form.getEmail().trim().toLowerCase() : "";
            if (email.isEmpty() || !email.endsWith("@uit.edu.mm")) {
                model.addAttribute("error", "Only @uit.edu.mm emails are allowed.");
                model.addAttribute("registerForm", form);
                populateRoleData(role, model);
                return "studentRegistration";
            }

            if ("student".equalsIgnoreCase(role) && form.getClassId() == null) {
                model.addAttribute("error", "Class is required for students.");
                model.addAttribute("registerForm", form);
                populateRoleData(role, model);
                return "studentRegistration";
            }
            if ("teacher".equalsIgnoreCase(role) && form.getFacultyId() == null) {
                model.addAttribute("error", "Faculty is required for teachers.");
                model.addAttribute("registerForm", form);
                populateRoleData(role, model);
                return "studentRegistration";
            }

            boolean emailTaken = switch (role.toLowerCase()) {
                case "student" -> studentRepository.findByEmail(email) != null;
                case "teacher" -> teacherRepository.findByEmail(email) != null;
                case "admin" -> adminRepository.findByEmail(email) != null;
                default -> true;
            };
            if (emailTaken) {
                model.addAttribute("error", "Email already exists.");
                model.addAttribute("registerForm", form);
                populateRoleData(role, model);
                return "studentRegistration";
            }

            String finalPhotoPath = form.getPhotoPath();
            if (finalPhotoPath != null && finalPhotoPath.startsWith("/temp/")) {
                File tempFile = new File("C:/lms-uploads" + finalPhotoPath);
                String finalDirPath = "C:/lms-uploads/" + role.toLowerCase();
                File finalDir = new File(finalDirPath);
                if (!finalDir.exists()) finalDir.mkdirs();
                File finalFile = new File(finalDir, tempFile.getName());
                if (!tempFile.renameTo(finalFile)) {
                    java.nio.file.Files.copy(tempFile.toPath(), finalFile.toPath());
                    tempFile.delete();
                }
                finalPhotoPath = "/" + role.toLowerCase() + "/" + finalFile.getName();
            }

            switch (role.toLowerCase()) {
                case "student" -> {
                    Student s = new Student();
                    s.setName(form.getName());
                    s.setEmail(email);
                    s.setPassword(passwordEncoder.encode(form.getPassword()));
                    s.setClassId(form.getClassId());
                    s.setPhotoPath(finalPhotoPath);
                    studentRepository.save(s);
                }
                case "teacher" -> {
                    Teacher t = new Teacher();
                    t.setName(form.getName());
                    t.setEmail(email);
                    t.setPassword(passwordEncoder.encode(form.getPassword()));
                    t.setFacultyId(form.getFacultyId());
                    t.setPhotoPath(finalPhotoPath);
                    teacherRepository.save(t);
                }
                case "admin" -> {
                    Admin a = new Admin();
                    a.setName(form.getName());
                    a.setEmail(email);
                    a.setPassword(passwordEncoder.encode(form.getPassword()));
                    a.setPhotoPath(finalPhotoPath);
                    adminRepository.save(a);
                }
            }

            return "redirect:/login";

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Registration failed: " + e.getMessage());
            model.addAttribute("registerForm", form);
            populateRoleData(role, model);
            return "studentRegistration";
        }
    }

    private void populateRoleData(String role, Model model) {
        if ("student".equalsIgnoreCase(role)) model.addAttribute("classes", classRepository.getAllClasses());
        else if ("teacher".equalsIgnoreCase(role)) model.addAttribute("faculties", facultyRepository.getAllFaculties());
    }

    // ========== Login/Logout ==========
    @GetMapping("/login")
    public String showLoginForm(Model model) {
        model.addAttribute("loginForm", new LoginForm());
        return "studentLogin";
    }

    @PostMapping("/login")
    public String login(@ModelAttribute LoginForm form, HttpSession session, Model model) {
        String role = form.getRole();
        if (role == null || role.isEmpty()) {
            model.addAttribute("error", "Please select a role");
            return "studentLogin";
        }

        try {
            switch (role.toLowerCase()) {
                case "student" -> {
                    Student student = studentRepository.findByEmail(form.getEmail());
                    if (student == null || !passwordEncoder.matches(form.getPassword(), student.getPassword())) {
                        model.addAttribute("error", "Invalid email or password");
                        return "studentLogin";
                    }
                    session.setAttribute("userRole", "student");
                    session.setAttribute("loggedInUser", student);
                    return "redirect:/studentDashboard";
                }
                case "teacher" -> {
                    Teacher teacher = teacherRepository.findByEmail(form.getEmail());
                    if (teacher == null || !passwordEncoder.matches(form.getPassword(), teacher.getPassword())) {
                        model.addAttribute("error", "Invalid email or password");
                        return "studentLogin";
                    }
                    session.setAttribute("userRole", "teacher");
                    session.setAttribute("loggedInUser", teacher);
                    return "redirect:/teacherDashboard";
                }
                case "admin" -> {
                    Admin admin = adminRepository.findByEmail(form.getEmail());
                    if (admin == null || !passwordEncoder.matches(form.getPassword(), admin.getPassword())) {
                        model.addAttribute("error", "Invalid email or password");
                        return "studentLogin";
                    }
                    session.setAttribute("userRole", "admin");
                    session.setAttribute("loggedInUser", admin);
                    return "redirect:/adminDashboard";
                }
                default -> {
                    model.addAttribute("error", "Invalid role selected");
                    return "studentLogin";
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Login failed: " + e.getMessage());
            return "studentLogin";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    // ========== Dashboards ==========
    @GetMapping("/studentDashboard")
    public String studentDashboard(HttpSession session, Model model) {
        Student student = getLoggedInStudent(session);
        if (student == null) return "redirect:/login";
        model.addAttribute("currentStudent", student);
        return "studentDashboard";
    }

    @GetMapping("/teacherDashboard")
    public String teacherDashboard(HttpSession session, Model model) {
        Teacher teacher = getLoggedInTeacher(session);
        if (teacher == null) return "redirect:/login";
        model.addAttribute("currentTeacher", teacher);
        return "teacherDashboard";
    }

    @GetMapping("/adminDashboard")
    public String adminDashboard(HttpSession session, Model model) {
        Admin admin = getLoggedInAdmin(session);
        if (admin == null) return "redirect:/login";
        model.addAttribute("currentAdmin", admin);

        try {
            List<Teacher> teachers = teacherRepository.getAllTeachers();
            model.addAttribute("teachers", teachers);

            Map<Integer, Integer> classCountMap = teachingAssignmentRepository.countClassesPerTeacher();
            Map<String, Integer> teacherClassCount = new HashMap<>();
            classCountMap.forEach((k, v) -> teacherClassCount.put(k.toString(), v));
            model.addAttribute("teacherClassCount", teacherClassCount);

            List<TeachingAssignmentFull> assignments = teachingAssignmentRepository.findAllWithDetails();
            model.addAttribute("assignments", assignments);

            List<ClassEntity> classes = classRepository.getAllClasses();
            model.addAttribute("classes", classes);
            model.addAttribute("subjects", subjectRepository.findAll());

            model.addAttribute("totalUsers", studentRepository.getAllStudents().size() + teachers.size());
            model.addAttribute("totalExams", testRepository.findAll().size());
            model.addAttribute("detectedCheating", 0);

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Failed to load dashboard data: " + e.getMessage());
        }
        return "adminDashboard";
    }

    // ========== REST helpers used by JSP ==========
    @GetMapping("/api/teachers/{teacherId}/faculty")
    @ResponseBody
    public Map<String, Object> getTeacherFaculty(@PathVariable Integer teacherId) {
        Teacher t = teacherRepository.findById(teacherId);
        Integer facultyId = (t != null) ? t.getFacultyId() : null;
        Map<String, Object> resp = new HashMap<>();
        resp.put("facultyId", facultyId);
        return resp;
    }

    @GetMapping("/api/subjectsByFaculty")
    @ResponseBody
    public List<Map<String, Object>> getSubjectsByFaculty(@RequestParam Integer facultyId) {
        List<Subject> all = subjectRepository.findAll();
        List<Map<String, Object>> out = new ArrayList<>();
        for (Subject s : all) {
            Integer f = facultyFromSubjectId(s.getSubjectId());
            if (f != null && f.equals(facultyId)) {
                Map<String, Object> m = new HashMap<>();
                m.put("id", s.getSubjectId());
                m.put("name", s.getName());
                out.add(m);
            }
        }
        return out;
    }

    @GetMapping("/api/teachers/{teacherId}/remaining-class-slots")
    @ResponseBody
    public Map<String, Object> remainingClassSlots(@PathVariable Integer teacherId) {
        int used = countDistinctClassesForTeacher(teacherId);
        int remaining = Math.max(0, 4 - used);
        Map<String, Object> resp = new HashMap<>();
        resp.put("used", used);
        resp.put("remaining", remaining);
        return resp;
    }

    // Bulk assign handler your JSP posts to (/assignClasses)
    @PostMapping("/assignClasses")
    public String assignClassesBulk(@RequestParam("teacherId") Integer teacherId,
                                    @RequestParam("classId") List<Integer> classIds,
                                    @RequestParam("subjectId") List<Integer> subjectIds,
                                    RedirectAttributes ra) {
        try {
            if (classIds == null || subjectIds == null || classIds.size() != subjectIds.size() || classIds.isEmpty()) {
                ra.addFlashAttribute("assign_error", "Please add at least one class & subject row.");
                ra.addFlashAttribute("activeSection", "add-assignment");
                return "redirect:/adminDashboard";
            }

            int already = countDistinctClassesForTeacher(teacherId);
            java.util.Set<Integer> existingClasses = teachingAssignmentRepository.findDistinctClassIdsByTeacher(teacherId);

            Teacher teacher = teacherRepository.findById(teacherId);
            if (teacher == null) {
                ra.addFlashAttribute("assign_error", "Invalid teacher.");
                ra.addFlashAttribute("activeSection", "add-assignment");
                return "redirect:/adminDashboard";
            }
            Integer teacherFaculty = teacher.getFacultyId();

            int created = 0;
            for (int i = 0; i < classIds.size(); i++) {
                Integer classId = classIds.get(i);
                Integer subjectId = subjectIds.get(i);
                if (classId == null || subjectId == null) continue;

                // (A) Faculty rule
                Integer subjectFaculty = facultyFromSubjectId(subjectId);
                if (teacherFaculty == null || subjectFaculty == null || !teacherFaculty.equals(subjectFaculty)) {
                    ra.addFlashAttribute("assign_error", "Subject " + subjectId + " does not match teacher’s faculty.");
                    ra.addFlashAttribute("activeSection", "add-assignment");
                    return "redirect:/adminDashboard";
                }

                // (B) FIRST: Prevent duplicate (Teacher, Class) -> your specific message
                if (teachingAssignmentRepository.existsByTeacherIdAndClassId(teacherId, classId)) {
                    ra.addFlashAttribute("assign_error", "This teacher is already assigned to this class.");
                    ra.addFlashAttribute("activeSection", "add-assignment");
                    return "redirect:/adminDashboard";
                }

                // (C) THEN: Only one teacher per (Class, Subject)
                if (teachingAssignmentRepository.existsByClassIdAndSubjectId(classId, subjectId)) {
                    ra.addFlashAttribute("assign_error", "Class " + classId + " & Subject " + subjectId + " already have a teacher.");
                    ra.addFlashAttribute("activeSection", "add-assignment");
                    return "redirect:/adminDashboard";
                }

                // (D) 4-class cap (count distinct classes)
                boolean isNewClassForTeacher = !existingClasses.contains(classId);
                if (isNewClassForTeacher && (already + 1) > 4) {
                    ra.addFlashAttribute("assign_error", "This teacher already has 4 classes. Cannot assign more.");
                    ra.addFlashAttribute("activeSection", "add-assignment");
                    return "redirect:/adminDashboard";
                }

                // Save
                TeachingAssignment ta = new TeachingAssignment();
                ta.setTeacherId(teacherId);
                ta.setClassId(classId);
                ta.setSubjectId(subjectId);
                teachingAssignmentRepository.save(ta);
                created++;

                if (isNewClassForTeacher) {
                    existingClasses.add(classId);
                    already++;
                }
            }


            if (created == 0) {
                ra.addFlashAttribute("assign_info", "No new assignment was created (duplicates or invalid rows).");
            } else {
                ra.addFlashAttribute("assign_success", "Created " + created + " assignment(s).");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ra.addFlashAttribute("assign_error", "Failed to assign class(es): " + e.getMessage());
        }

        ra.addFlashAttribute("activeSection", "add-assignment");
	    // stay on Add Assignment after reload
	    return "redirect:/adminDashboard#add-assignment";

    }

    // ========= helpers =========
    private Student getLoggedInStudent(HttpSession session) {
        Object obj = session.getAttribute("loggedInUser");
        return (obj instanceof Student) ? (Student) obj : null;
    }
    private Teacher getLoggedInTeacher(HttpSession session) {
        Object obj = session.getAttribute("loggedInUser");
        return (obj instanceof Teacher) ? (Teacher) obj : null;
    }
    private Admin getLoggedInAdmin(HttpSession session) {
        Object obj = session.getAttribute("loggedInUser");
        return (obj instanceof Admin) ? (Admin) obj : null;
    }
}
