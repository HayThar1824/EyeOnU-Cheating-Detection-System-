package com.lms.service;

import com.lms.model.MCQQuestion;
import com.lms.repository.McqQuestionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class McqQuestionService {

    @Autowired
    private McqQuestionRepository mcqQuestionRepository;

    public void save(MCQQuestion mcq) {
        mcqQuestionRepository.save(mcq);
    }
     public int countByTestId(int testId) {
            return mcqQuestionRepository.countByTestId(testId);
        
            
    }
}
