package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.AnswerRecord;

import java.util.List;

public interface AnswerRecordService extends IService<AnswerRecord> {
    /**
     * 保存答题记录
     * @param answerRecord 答题记录
     * @return 保存结果
     */
    boolean saveAnswerRecord(AnswerRecord answerRecord);

    /**
     * 批量保存答题记录
     * @param answerRecords 答题记录列表
     * @return 保存结果
     */
    boolean saveBatchAnswerRecords(List<AnswerRecord> answerRecords);

    /**
     * 获取考试记录的所有答题记录
     * @param examRecordId 考试记录ID
     * @return 答题记录列表
     */
    List<AnswerRecord> getAnswerRecordsByExamRecordId(Long examRecordId);

    /**
     * 根据考试记录ID和题目ID获取答题记录
     * @param examRecordId 考试记录ID
     * @param questionId 题目ID
     * @return 答题记录
     */
    AnswerRecord getAnswerRecordByExamRecordIdAndQuestionId(Long examRecordId, Long questionId);
}
