package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.Paper;
import com.example.examsystem.entity.PaperQuestion;

import java.util.List;
import java.util.Map;

public interface PaperService extends IService<Paper> {
    /**
     * 获取所有试卷列表
     * @return 试卷列表
     */
    List<Paper> getAllPapers();

    /**
     * 根据试卷ID获取试卷信息
     * @param id 试卷ID
     * @return 试卷信息
     */
    Paper getPaperById(Long id);

    /**
     * 根据试卷ID获取包含题目列表的试卷信息
     * @param id 试卷ID
     * @return 试卷信息
     */
    Paper getPaperWithQuestions(Long id);

    /**
     * 添加试卷
     * @param paper 试卷信息
     * @return 试卷ID
     */
    Long addPaper(Paper paper);

    /**
     * 更新试卷
     * @param paper 试卷信息
     * @return 更新结果
     */
    boolean updatePaper(Paper paper);

    /**
     * 删除试卷
     * @param id 试卷ID
     * @return 删除结果
     */
    boolean deletePaper(Long id);

    /**
     * 获取试卷的题目列表
     * @param paperId 试卷ID
     * @return 题目列表
     */
    List<PaperQuestion> getPaperQuestions(Long paperId);

    /**
     * 添加题目到试卷
     * @param paperQuestion 试卷题目关系
     * @return 添加结果
     */
    boolean addPaperQuestion(PaperQuestion paperQuestion);

    /**
     * 从试卷中移除题目
     * @param paperId 试卷ID
     * @param questionId 题目ID
     * @return 移除结果
     */
    boolean removePaperQuestion(Long paperId, Long questionId);

    /**
     * 更新试卷题目分值
     * @param paperQuestion 试卷题目关系
     * @return 更新结果
     */
    boolean updatePaperQuestionScore(PaperQuestion paperQuestion);

    /**
     * 自动组卷
     * @param paper 试卷基本信息
     * @param questionConfig 题目配置（包含各类型、各难度题目数量和分值）
     * @return 生成的试卷ID
     */
    Long autoGeneratePaper(Paper paper, Map<String, Object> questionConfig);
}
