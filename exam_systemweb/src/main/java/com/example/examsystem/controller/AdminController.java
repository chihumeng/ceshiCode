package com.example.examsystem.controller;

import com.example.examsystem.entity.Paper;
import com.example.examsystem.entity.ExamRecord;
import com.example.examsystem.service.ExamRecordService;
import com.example.examsystem.service.PaperService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import javax.annotation.Resource;
import java.util.List;
import java.util.Map;

@Controller
public class AdminController {

    @Resource
    private ExamRecordService examRecordService;

    @Resource
    private PaperService paperService;

    // 考试结果统计页面
    @GetMapping("/admin/statistics")
    public String statistics(Model model) {
        // 获取所有试卷的考试统计数据
        List<Map<String, Object>> statistics = examRecordService.getAllPapersExamStatistics();
        model.addAttribute("statistics", statistics);
        return "admin/statistics/index";
    }

    // 单个试卷的详细考试记录
    @GetMapping("/admin/statistics/paper/{paperId}")
    public String paperStatistics(@PathVariable("paperId") Long paperId, Model model) {
        // 获取试卷信息
        Paper paper = paperService.getById(paperId);
        if (paper == null) {
            return "redirect:/admin/statistics";
        }
        
        // 获取该试卷的统计信息
        Map<String, Object> paperStats = examRecordService.getPaperExamStatistics(paperId);
        // 获取该试卷的所有考试记录
        List<ExamRecord> examRecords = examRecordService.getExamRecordsByPaperId(paperId);
        
        model.addAttribute("paper", paper);
        model.addAttribute("paperStats", paperStats);
        model.addAttribute("examRecords", examRecords);
        return "admin/statistics/paper";
    }
}