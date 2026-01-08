package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.ExamRecord;
import com.example.examsystem.entity.Paper;
import com.example.examsystem.mapper.ExamRecordMapper;
import com.example.examsystem.service.ExamRecordService;
import com.example.examsystem.service.PaperService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Date;
import java.util.List;
import java.util.concurrent.TimeUnit;

@Service
public class ExamRecordServiceImpl extends ServiceImpl<ExamRecordMapper, ExamRecord> implements ExamRecordService {

    @Resource
    private PaperService paperService;

    @Override
    public Long startExam(Long userId, Long paperId) {
        ExamRecord examRecord = new ExamRecord();
        examRecord.setUserId(userId);
        examRecord.setPaperId(paperId);
        examRecord.setStartTime(new Date());
        examRecord.setStatus(1); // 进行中
        
        if (save(examRecord)) {
            return examRecord.getId();
        } else {
            return null;
        }
    }

    @Override
    public boolean submitExam(Long examRecordId, Integer totalScore) {
        ExamRecord examRecord = new ExamRecord();
        examRecord.setId(examRecordId);
        examRecord.setEndTime(new Date());
        examRecord.setTotalScore(totalScore);
        examRecord.setStatus(2); // 已完成
        
        return updateById(examRecord);
    }

    @Override
    public List<ExamRecord> getExamRecordsByUserId(Long userId) {
        QueryWrapper<ExamRecord> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("user_id", userId);
        queryWrapper.orderByDesc("start_time");
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public ExamRecord getExamRecordById(Long id) {
        return baseMapper.selectById(id);
    }

    @Override
    public boolean isExamExpired(ExamRecord examRecord, Paper paper) {
        if (examRecord.getStatus() == 2) { // 已完成
            return false;
        }
        
        Date now = new Date();
        long diff = now.getTime() - examRecord.getStartTime().getTime();
        long minutes = TimeUnit.MILLISECONDS.toMinutes(diff);
        
        return minutes > paper.getExamTime();
    }
}
