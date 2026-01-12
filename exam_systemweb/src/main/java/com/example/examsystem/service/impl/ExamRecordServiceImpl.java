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
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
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

    @Override
    public Map<String, Object> getPaperExamStatistics(Long paperId) {
        // 获取试卷信息
        Paper paper = paperService.getById(paperId);
        if (paper == null) {
            return null;
        }

        // 获取该试卷的所有已完成考试记录
        QueryWrapper<ExamRecord> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("paper_id", paperId);
        queryWrapper.eq("status", 2); // 已完成
        List<ExamRecord> examRecords = baseMapper.selectList(queryWrapper);

        Map<String, Object> statistics = new HashMap<>();
        statistics.put("paperId", paperId);
        statistics.put("paperName", paper.getName());
        statistics.put("totalParticipants", examRecords.size());

        if (examRecords.isEmpty()) {
            statistics.put("averageScore", 0);
            statistics.put("highestScore", 0);
            statistics.put("lowestScore", 0);
            statistics.put("passRate", 0);
            return statistics;
        }

        // 计算总分、最高分、最低分
        int totalScore = 0;
        int highestScore = Integer.MIN_VALUE;
        int lowestScore = Integer.MAX_VALUE;
        int passCount = 0;
        int passScore = (int) (paper.getTotalScore() * 60 / 100); // 60%及格

        for (ExamRecord record : examRecords) {
            int score = record.getTotalScore();
            totalScore += score;
            highestScore = Math.max(highestScore, score);
            lowestScore = Math.min(lowestScore, score);
            if (score >= passScore) {
                passCount++;
            }
        }

        double averageScore = (double) totalScore / examRecords.size();
        double passRate = (double) passCount / examRecords.size() * 100;

        statistics.put("averageScore", Math.round(averageScore * 100.0) / 100.0);
        statistics.put("highestScore", highestScore);
        statistics.put("lowestScore", lowestScore);
        statistics.put("passRate", Math.round(passRate * 100.0) / 100.0);

        return statistics;
    }

    @Override
    public List<ExamRecord> getExamRecordsByPaperId(Long paperId) {
        QueryWrapper<ExamRecord> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("paper_id", paperId);
        queryWrapper.orderByDesc("start_time");
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public List<Map<String, Object>> getAllPapersExamStatistics() {
        List<Paper> papers = paperService.list();
        List<Map<String, Object>> allStatistics = new ArrayList<>();

        for (Paper paper : papers) {
            Map<String, Object> statistics = getPaperExamStatistics(paper.getId());
            if (statistics != null) {
                allStatistics.add(statistics);
            }
        }

        return allStatistics;
    }
}
