package com.example.JavaQuizeApp.service;

import java.util.List;
import java.util.ArrayList;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import java.util.Optional;

import com.example.JavaQuizeApp.dao.QuestionDao;
import com.example.JavaQuizeApp.dao.QuizDao;
import com.example.JavaQuizeApp.model.Question;
import com.example.JavaQuizeApp.model.QuestionWrapper;
import com.example.JavaQuizeApp.model.Quiz;
import com.example.JavaQuizeApp.model.Response;

import org.springframework.http.HttpStatus;

@Service
public class QizeService {

    @Autowired
    QuizDao quizDao;
    @Autowired
    QuestionDao questionDao;

    public ResponseEntity<String> createQuize(String category, int numQ, String title) {

        List<Question> questions = questionDao.findRandomQuestionByCategory(category, PageRequest.of(0, numQ));

        Quiz quiz = new Quiz(); 
        quiz.setTitle(title);
        quiz.setQuestions(questions);
        quizDao.save(quiz);

        return new ResponseEntity<>("Success", HttpStatus.OK);
    }

    public ResponseEntity<List<QuestionWrapper>> getQuizQuestions(Integer id) {
        
        Optional<Quiz> quiz = quizDao.findById(id);
        List<Question> questionsFromDb = quiz.get().getQuestions();
        List<QuestionWrapper> questionsForUser = new ArrayList<>();
        for(Question q : questionsFromDb){
            questionsForUser.add(new QuestionWrapper(q.getId(), q.getQuestion_title(), q.getOption1(), q.getOption2(), q.getOption3(), q.getOption4()));
        }
        return new ResponseEntity<>(questionsForUser, HttpStatus.OK);
    }

    public ResponseEntity<Integer> calculateResult(Integer id, List<Response> responses) {
        Quiz quiz = quizDao.findById(id).get();
        List<Question> questions = quiz.getQuestions();
        int right = 0;
        int i = 0;
        
        for(Response res : responses){
            if(res.getResponse().equals(questions.get(i).getRight_answer())){
                right++;
            }
            i++;
        }
        return new ResponseEntity<>(right, HttpStatus.OK);
    } 
}

