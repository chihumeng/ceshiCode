package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.Paper;
import com.example.examsystem.entity.PaperQuestion;
import com.example.examsystem.mapper.PaperMapper;
import com.example.examsystem.mapper.PaperQuestionMapper;
import com.example.examsystem.service.PaperService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Date;
import java.util.List;
import java.util.Map;

@Service
public class PaperServiceImpl extends ServiceImpl<PaperMapper, Paper> implements PaperService {

    @Resource
    private PaperQuestionMapper paperQuestionMapper;

    @Override
    public List<Paper> getAllPapers() {
        return baseMapper.selectList(null);
    }

    @Override
    public Paper getPaperById(Long id) {
        return getById(id);
    }

    @Override
    public Paper getPaperWithQuestions(Long id) {
        Paper paper = getById(id);
        if (paper != null) {
            // 这里可以添加获取题目的逻辑
            List<PaperQuestion> questions = getPaperQuestions(id);
            // 注意：Paper类中可能没有questions字段，需要根据实际情况调整
        }
        return paper;
    }

    @Override
    @Transactional
    public Long addPaper(Paper paper) {
        // 设置创建时间和更新时间
        Date now = new Date();
        paper.setCreateTime(now);
        paper.setUpdateTime(now);
        
        // 保存试卷
        if (save(paper)) {
            return paper.getId();
        }
        return null;
    }

    @Override
    @Transactional
    public boolean updatePaper(Paper paper) {
        // 设置更新时间
        paper.setUpdateTime(new Date());
        
        // 更新试卷
        return updateById(paper);
    }

    @Override
    @Transactional
    public boolean deletePaper(Long id) {
        // 删除试卷题目关系
        QueryWrapper<PaperQuestion> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("paper_id", id);
        paperQuestionMapper.delete(queryWrapper);
        
        // 删除试卷
        return removeById(id);
    }

    @Override
    public List<PaperQuestion> getPaperQuestions(Long paperId) {
        QueryWrapper<PaperQuestion> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("paper_id", paperId);
        queryWrapper.orderByAsc("sort");
        return paperQuestionMapper.selectList(queryWrapper);
    }

    @Override
    @Transactional
    public boolean addPaperQuestion(PaperQuestion paperQuestion) {
        return paperQuestionMapper.insert(paperQuestion) > 0;
    }

    @Override
    @Transactional
    public boolean removePaperQuestion(Long paperId, Long questionId) {
        QueryWrapper<PaperQuestion> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("paper_id", paperId);
        queryWrapper.eq("question_id", questionId);
        return paperQuestionMapper.delete(queryWrapper) > 0;
    }

    @Override
    @Transactional
    public boolean updatePaperQuestionScore(PaperQuestion paperQuestion) {
        QueryWrapper<PaperQuestion> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("paper_id", paperQuestion.getPaperId());
        queryWrapper.eq("question_id", paperQuestion.getQuestionId());
        return paperQuestionMapper.update(paperQuestion, queryWrapper) > 0;
    }

    @Override
    public Long autoGeneratePaper(Paper paper, Map<String, Object> questionConfig) {
        // 设置创建时间和更新时间
        Date now = new Date();
        paper.setCreateTime(now);
        paper.setUpdateTime(now);
        
        // 保存试卷
        if (!save(paper)) {
            return null;
        }
        
        // 这里需要根据questionConfig自动生成试卷题目，目前只是简单实现
        // 实际项目中需要根据题目类型、难度、数量等条件从题库中随机选择题目
        
        return paper.getId();
    }
}
