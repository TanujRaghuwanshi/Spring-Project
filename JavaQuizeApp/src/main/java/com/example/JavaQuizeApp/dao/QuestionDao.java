package com.example.JavaQuizeApp.dao;

import java.util.List;

import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.example.JavaQuizeApp.model.Question;

@Repository
public interface QuestionDao extends JpaRepository<Question, Integer> {

    List<Question> findByCategory(String category);

    @Query(value = "SELECT * FROM javaquizeapp q WHERE q.category = :category ORDER BY RAND()", nativeQuery = true)
    List<Question> findRandomQuestionByCategory(@Param("category") String category, Pageable pageable);

}
