package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.Question;

import java.util.List;

public interface QuestionService extends IService<Question> {
    /**
     * 根据条件查询题目列表
     * @param categoryId 分类ID
     * @param difficulty 难度
     * @param type 题目类型
     * @return 题目列表
     */
    List<Question> getQuestions(Long categoryId, Integer difficulty, Integer type);

    /**
     * 根据条件分页查询题目列表
     * @param page 分页信息
     * @param categoryId 分类ID
     * @param difficulty 难度
     * @param type 题目类型
     * @return 分页题目列表
     */
    com.baomidou.mybatisplus.core.metadata.IPage<Question> getQuestionsPage(com.baomidou.mybatisplus.extension.plugins.pagination.Page<Question> page, Long categoryId, Integer difficulty, Integer type);

    /**
     * 添加题目
     * @param question 题目信息
     * @return 添加结果
     */
    boolean addQuestion(Question question);

    /**
     * 更新题目
     * @param question 题目信息
     * @return 更新结果
     */
    boolean updateQuestion(Question question);

    /**
     * 删除题目
     * @param id 题目ID
     * @return 删除结果
     */
    boolean deleteQuestion(Long id);

    /**
     * 批量删除题目
     * @param ids 题目ID列表
     * @return 删除结果
     */
    boolean batchDeleteQuestions(List<Long> ids);

    /**
     * 根据分类ID统计题目数量
     * @param categoryId 分类ID
     * @return 题目数量
     */
    long countByCategoryId(Long categoryId);

    /**
     * 根据条件随机获取指定数量的题目
     * @param categoryId 分类ID
     * @param difficulty 难度
     * @param type 题目类型
     * @param count 题目数量
     * @return 随机题目列表
     */
    List<Question> getRandomQuestions(Long categoryId, Integer difficulty, Integer type, Integer count);

    /**
     * 根据条件统计题目数量
     * @param categoryId 分类ID
     * @param difficulty 难度
     * @param type 题目类型
     * @return 题目数量
     */
    long countQuestions(Long categoryId, Integer difficulty, Integer type);
}
