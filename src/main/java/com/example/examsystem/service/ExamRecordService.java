package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.ExamRecord;
import com.example.examsystem.entity.Paper;

import java.util.Date;
import java.util.List;

public interface ExamRecordService extends IService<ExamRecord> {
    /**
     * 开始考试
     * @param userId 用户ID
     * @param paperId 试卷ID
     * @return 考试记录ID
     */
    Long startExam(Long userId, Long paperId);

    /**
     * 提交考试
     * @param examRecordId 考试记录ID
     * @param totalScore 总分
     * @return 提交结果
     */
    boolean submitExam(Long examRecordId, Integer totalScore);

    /**
     * 获取用户的考试记录
     * @param userId 用户ID
     * @return 考试记录列表
     */
    List<ExamRecord> getExamRecordsByUserId(Long userId);

    /**
     * 获取考试记录详情
     * @param id 考试记录ID
     * @return 考试记录详情
     */
    ExamRecord getExamRecordById(Long id);

    /**
     * 检查考试是否已过期
     * @param examRecord 考试记录
     * @return 是否已过期
     */
    boolean isExamExpired(ExamRecord examRecord, Paper paper);
}
