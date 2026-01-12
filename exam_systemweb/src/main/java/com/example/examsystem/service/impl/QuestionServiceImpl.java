package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.Question;
import com.example.examsystem.mapper.QuestionMapper;
import com.example.examsystem.service.QuestionService;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class QuestionServiceImpl extends ServiceImpl<QuestionMapper, Question> implements QuestionService {

    @Override
    public List<Question> getQuestions(Long categoryId, Integer difficulty, Integer type) {
        QueryWrapper<Question> queryWrapper = new QueryWrapper<>();
        
        if (categoryId != null && categoryId != 0) {
            queryWrapper.eq("category_id", categoryId);
        }
        
        if (difficulty != null && difficulty != 0) {
            queryWrapper.eq("difficulty", difficulty);
        }
        
        if (type != null && type != 0) {
            queryWrapper.eq("type", type);
        }
        
        queryWrapper.orderByDesc("create_time");
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public com.baomidou.mybatisplus.core.metadata.IPage<Question> getQuestionsPage(com.baomidou.mybatisplus.extension.plugins.pagination.Page<Question> page, Long categoryId, Integer difficulty, Integer type) {
        QueryWrapper<Question> queryWrapper = new QueryWrapper<>();
        
        if (categoryId != null && categoryId != 0) {
            queryWrapper.eq("category_id", categoryId);
        }
        
        if (difficulty != null && difficulty != 0) {
            queryWrapper.eq("difficulty", difficulty);
        }
        
        if (type != null && type != 0) {
            queryWrapper.eq("type", type);
        }
        
        queryWrapper.orderByDesc("create_time");
        return baseMapper.selectPage(page, queryWrapper);
    }

    @Override
    public boolean addQuestion(Question question) {
        Date now = new Date();
        question.setCreateTime(now);
        question.setUpdateTime(now);
        return save(question);
    }

    @Override
    public boolean updateQuestion(Question question) {
        question.setUpdateTime(new Date());
        return updateById(question);
    }

    @Override
    public boolean deleteQuestion(Long id) {
        return removeById(id);
    }

    @Override
    public boolean batchDeleteQuestions(List<Long> ids) {
        return removeByIds(ids);
    }

    @Override
    public long countByCategoryId(Long categoryId) {
        QueryWrapper<Question> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("category_id", categoryId);
        return baseMapper.selectCount(queryWrapper);
    }

    @Override
    public List<Question> getRandomQuestions(Long categoryId, Integer difficulty, Integer type, Integer count) {
        QueryWrapper<Question> queryWrapper = new QueryWrapper<>();
        
        if (categoryId != null && categoryId != 0) {
            queryWrapper.eq("category_id", categoryId);
        }
        
        if (difficulty != null && difficulty != 0) {
            queryWrapper.eq("difficulty", difficulty);
        }
        
        if (type != null && type != 0) {
            queryWrapper.eq("type", type);
        }
        
        // 使用随机排序并限制数量
        queryWrapper.last("ORDER BY RAND() LIMIT " + count);
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public long countQuestions(Long categoryId, Integer difficulty, Integer type) {
        QueryWrapper<Question> queryWrapper = new QueryWrapper<>();
        
        if (categoryId != null && categoryId != 0) {
            queryWrapper.eq("category_id", categoryId);
        }
        
        if (difficulty != null && difficulty != 0) {
            queryWrapper.eq("difficulty", difficulty);
        }
        
        if (type != null && type != 0) {
            queryWrapper.eq("type", type);
        }
        
        return baseMapper.selectCount(queryWrapper);
    }
}
