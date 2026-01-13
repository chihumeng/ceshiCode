package com.example.examsystem.controller;

import com.example.examsystem.service.QuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.example.examsystem.service.ExamRecordService;
import com.example.examsystem.service.UserService;
import com.example.examsystem.service.PaperService;

/**
 * 后台管理控制器
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private PaperService examService;
    
    @Autowired
    private QuestionService questionService;
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private ExamRecordService examRecordService;

    /**
     * 后台首页
     */
    @GetMapping("/index")
    @Cacheable(value = "dashboardStats", key = "'adminStats'")
    public String index(Model model) {
        // 统计数据
        long examCount = examService.count();
        long questionCount = questionService.count();
        long userCount = userService.count();
        long recordCount = examRecordService.count();
        
        // 添加到模型
        model.addAttribute("examCount", examCount);
        model.addAttribute("questionCount", questionCount);
        model.addAttribute("userCount", userCount);
        model.addAttribute("recordCount", recordCount);
        
        return "index"; // 返回index.jsp
    }

    /**
     * 考试管理页面
     */
    @GetMapping("/exam/list")
    public String examList() {
        return "admin/exam/list"; // 返回admin/exam/list.jsp
    }

    /**
     * 题目管理页面
     */
    @GetMapping("/question/list")
    public String questionList() {
        return "/question/list"; // 返回admin/question/list.jsp
    }

    /**
     * 答案管理页面
     */
    @GetMapping("/answer/list")
    public String answerList() {
        return "admin/answer/list"; // 返回admin/answer/list.jsp
    }

    /**
     * 考试记录管理页面
     */
    @GetMapping("/record/list")
    public String recordList() {
        return "admin/record/list"; // 返回admin/record/list.jsp
    }

    /**
     * 用户管理页面
     */
    @GetMapping("/user/list")
    public String userList() {
        return "admin/user/list"; // 返回admin/user/list.jsp
    }
}
