package com.example.examsystem.entity;

import lombok.Data;

@Data
public class PaperQuestion {
    private Long id;
    private Long paperId;
    private Long questionId;
    private Double questionScore;
    private Integer sort;
}