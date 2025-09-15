package com.lms.service;

import com.lms.model.ESSAYQuestion;
import com.lms.repository.EssayQuestionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class EssayQuestionService {

    @Autowired
    private EssayQuestionRepository essayQuestionRepository;

    public int saveEssay(ESSAYQuestion question) {
        return essayQuestionRepository.save(question);
    }
}
