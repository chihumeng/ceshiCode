package com.example.examsystem.entity;

import lombok.Data;
import java.util.Date;

@Data
public class ExamRecord {
    private Long id;
    private Long userId;
    private Long paperId;
    private Date startTime;
    private Date endTime;
    private Double totalScore;
    private Double score;
    private Integer status;
}