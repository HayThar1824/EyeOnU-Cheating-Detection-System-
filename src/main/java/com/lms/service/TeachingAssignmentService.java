package com.lms.service;

import java.util.List;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.lms.model.Subject;
import com.lms.repository.SubjectRepository;  // Import the SubjectRepository
import com.lms.repository.TeachingAssignmentRepository;

@Service
public class TeachingAssignmentService {

    @Autowired
    private TeachingAssignmentRepository teachingAssignmentRepository;
    
    @Autowired
    private SubjectRepository subjectRepository;  // Add this line to inject SubjectRepository

    // Fetch the distinct class IDs assigned to the teacher
    public Set<Integer> getAssignedClassIds(int teacherId) {
        return teachingAssignmentRepository.findDistinctClassIdsByTeacher(teacherId);
    }
    
    public List<Subject> getAssignedSubjectsByTeacher(int teacherId) {
        List<Integer> assignedSubjectIds = teachingAssignmentRepository.findDistinctSubjectIdsByTeacher(teacherId);
        System.out.println("Assigned Subject IDs: " + assignedSubjectIds); // Debugging line
        return subjectRepository.findSubjectsByIds(assignedSubjectIds); // Fetch actual subjects
    }

}
