package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.ExamRecord;
import com.example.examsystem.entity.Paper;

import java.util.Date;
import java.util.List;
import java.util.Map;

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

    /**
     * 统计试卷的考试结果
     * @param paperId 试卷ID
     * @return 统计结果
     */
    Map<String, Object> getPaperExamStatistics(Long paperId);

    /**
     * 获取试卷的所有考试记录
     * @param paperId 试卷ID
     * @return 考试记录列表
     */
    List<ExamRecord> getExamRecordsByPaperId(Long paperId);

    /**
     * 获取所有试卷的考试统计
     * @return 统计结果列表
     */
    List<Map<String, Object>> getAllPapersExamStatistics();
}
