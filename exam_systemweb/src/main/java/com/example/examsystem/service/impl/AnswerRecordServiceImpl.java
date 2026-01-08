package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.AnswerRecord;
import com.example.examsystem.mapper.AnswerRecordMapper;
import com.example.examsystem.service.AnswerRecordService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AnswerRecordServiceImpl extends ServiceImpl<AnswerRecordMapper, AnswerRecord> implements AnswerRecordService {

    @Override
    public boolean saveAnswerRecord(AnswerRecord answerRecord) {
        return save(answerRecord);
    }

    @Override
    public boolean saveBatchAnswerRecords(List<AnswerRecord> answerRecords) {
        return saveBatch(answerRecords);
    }

    @Override
    public List<AnswerRecord> getAnswerRecordsByExamRecordId(Long examRecordId) {
        QueryWrapper<AnswerRecord> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("exam_record_id", examRecordId);
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public AnswerRecord getAnswerRecordByExamRecordIdAndQuestionId(Long examRecordId, Long questionId) {
        QueryWrapper<AnswerRecord> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("exam_record_id", examRecordId);
        queryWrapper.eq("question_id", questionId);
        return baseMapper.selectOne(queryWrapper);
    }
}
