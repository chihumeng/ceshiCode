package com.example.examsystem.entity;

import lombok.Data;

@Data
public class AnswerRecord {
    private Long id;
    private Long examRecordId;
    private Long questionId;
    private String userAnswer;
    private String correctAnswer;
    private Double score;
    private Integer isCorrect;
}