package com.lms.service;

import com.lms.model.ClassEntity;
import com.lms.repository.ClassRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ClassService {

    @Autowired
    private ClassRepository classRepository;

    public List<ClassEntity> getAllClasses() {
        return classRepository.getAllClasses();
    }

    public ClassEntity findById(int id) {
        return classRepository.findById(id);
    }
}
