package com.example.JavaQuizeApp.dao;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.JavaQuizeApp.model.Quiz;

public interface QuizDao extends JpaRepository<Quiz, Integer> {

    
}
