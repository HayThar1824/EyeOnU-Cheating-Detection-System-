package com.lms.controllers;

import com.lms.model.TeachingAssignment;
import com.lms.model.Subject;
import com.lms.model.Teacher;
import com.lms.repository.TeacherRepository;
import com.lms.repository.ClassRepository;
import com.lms.repository.TeachingAssignmentRepository;
import com.lms.repository.SubjectRepository;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class TeachingAssignmentController {

    private final TeachingAssignmentRepository teachingAssignmentRepository;
    private final TeacherRepository teacherRepository;
    private final ClassRepository classRepository;
    private final SubjectRepository subjectRepository;

    public TeachingAssignmentController(TeachingAssignmentRepository teachingAssignmentRepository,
                                        TeacherRepository teacherRepository,
                                        ClassRepository classRepository,
                                        SubjectRepository subjectRepository) {
        this.teachingAssignmentRepository = teachingAssignmentRepository;
        this.teacherRepository = teacherRepository;
        this.classRepository = classRepository;
        this.subjectRepository = subjectRepository;
    }

    // 3rd digit from right in Subject_ID => facultyId
    private Integer facultyFromSubjectId(Integer subjectId) {
        if (subjectId == null || subjectId < 100) return null;
        return (subjectId / 100) % 10;
    }

    // If someone hits /viewAssignments directly, bounce to dashboard with correct tab
    @GetMapping("/viewAssignments")
    public String viewAssignments(RedirectAttributes ra) {
        ra.addFlashAttribute("activeSection", "view-assignments");
        return "redirect:/adminDashboard#view-assignments";
    }

    // Single-row assign (if you use /assignClass anywhere)
    @PostMapping("/assignClass")
    public String assignClassToTeacher(@RequestParam("teacherId") Integer teacherId,
                                       @RequestParam("classId") Integer classId,
                                       @RequestParam("subjectId") Integer subjectId,
                                       RedirectAttributes ra) {
        try {
            // Prevent duplicate (teacher, class)
            if (teachingAssignmentRepository.existsByTeacherIdAndClassId(teacherId, classId)) {
                ra.addFlashAttribute("assign_error", "This teacher is already assigned to that class.");
                ra.addFlashAttribute("activeSection", "add-assignment");
                return "redirect:/adminDashboard#add-assignment";
            }

            Teacher teacher = teacherRepository.findById(teacherId);
            Subject subject = subjectRepository.findById(subjectId);
            if (teacher == null || subject == null) {
                ra.addFlashAttribute("assign_error", "Invalid teacher or subject.");
                ra.addFlashAttribute("activeSection", "add-assignment");
                return "redirect:/adminDashboard#add-assignment";
            }

            Integer teacherFaculty = teacher.getFacultyId();
            Integer subjectFaculty = facultyFromSubjectId(subject.getSubjectId());
            if (teacherFaculty == null || subjectFaculty == null || !teacherFaculty.equals(subjectFaculty)) {
                ra.addFlashAttribute("assign_error", "Selected subject does not match the teacher's faculty.");
                ra.addFlashAttribute("activeSection", "add-assignment");
                return "redirect:/adminDashboard#add-assignment";
            }

            // Save
            TeachingAssignment ta = new TeachingAssignment();
            ta.setTeacherId(teacherId);
            ta.setClassId(classId);
            ta.setSubjectId(subjectId);
            teachingAssignmentRepository.save(ta);

            ra.addFlashAttribute("assign_success", "Class assigned successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            ra.addFlashAttribute("assign_error", "Failed to assign class: " + e.getMessage());
        }
        ra.addFlashAttribute("activeSection", "add-assignment");
        return "redirect:/adminDashboard#add-assignment";
    }

    @GetMapping("/deleteAssignment/{id}")
    public String deleteAssignment(@PathVariable int id, RedirectAttributes ra) {
        try {
            teachingAssignmentRepository.deleteById(id);
            ra.addFlashAttribute("delete_success", "Assignment deleted.");
        } catch (Exception e) {
            e.printStackTrace();
            ra.addFlashAttribute("delete_error", "Failed to delete assignment: " + e.getMessage());
        }
        ra.addFlashAttribute("activeSection", "view-assignments");
        return "redirect:/adminDashboard#view-assignments";
    }
}
