package com.lms.service;

import com.lms.dto.LoginForm;
import com.lms.dto.RegisterForm;
import com.lms.model.Student;
import com.lms.model.Teacher;
import com.lms.model.Admin;
import com.lms.repository.StudentRepository;
import com.lms.repository.TeacherRepository;
import com.lms.repository.AdminRepository;
import org.springframework.security.crypto.bcrypt.BCrypt;
import org.springframework.stereotype.Service;

@Service
public class StudentService {

	private final StudentRepository studentRepo;
    private final TeacherRepository teacherRepo;
    private final AdminRepository adminRepo;
    
    public StudentService(StudentRepository studentRepo, TeacherRepository teacherRepo, AdminRepository adminRepo) {
    	this.studentRepo = studentRepo;
        this.teacherRepo = teacherRepo;
        this.adminRepo = adminRepo;
    }

 // ✅ Register depending on role
    public boolean register(RegisterForm form, String photoPath, String role) {
        String hashed = BCrypt.hashpw(form.getPassword(), BCrypt.gensalt());

        switch (role.toLowerCase()) {
            case "student":
                if (studentRepo.findByEmail(form.getEmail()) != null) return false;
                Student s = new Student();
                s.setName(form.getName());
                s.setEmail(form.getEmail());
                s.setClassId(form.getClassId());
                s.setPassword(hashed);
                s.setPhotoPath(photoPath);
                return studentRepo.save(s) > 0;

            case "teacher":
                if (teacherRepo.findByEmail(form.getEmail()) != null) return false;
                Teacher t = new Teacher();
                t.setName(form.getName());
                t.setEmail(form.getEmail());
                t.setFacultyId(form.getFacultyId());
                t.setPassword(hashed);
                t.setPhotoPath(photoPath);
                return teacherRepo.save(t) > 0;

            case "admin":
                if (adminRepo.findByEmail(form.getEmail()) != null) return false;
                Admin a = new Admin();
                a.setName(form.getName());
                a.setEmail(form.getEmail());
                a.setPassword(hashed);
                a.setPhotoPath(photoPath);
                return adminRepo.save(a) > 0;

            default:
                throw new IllegalArgumentException("Unknown role: " + role);
        }
    }

    // ✅ Login depending on role
    public Object authenticate(LoginForm form) {
        String role = form.getRole();

        switch (role.toLowerCase()) {
            case "student":
                Student s = studentRepo.findByEmail(form.getEmail());
                if (s != null && BCrypt.checkpw(form.getPassword(), s.getPassword())) return s;
                break;

            case "teacher":
                Teacher t = teacherRepo.findByEmail(form.getEmail());
                if (t != null && BCrypt.checkpw(form.getPassword(), t.getPassword())) return t;
                break;

            case "admin":
                Admin a = adminRepo.findByEmail(form.getEmail());
                if (a != null && BCrypt.checkpw(form.getPassword(), a.getPassword())) return a;
                break;
        }

        return null;
    }

}
