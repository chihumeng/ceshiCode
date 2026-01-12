package com.example.examsystem.controller;

import com.example.examsystem.entity.ExamRecord;
import com.example.examsystem.entity.Paper;
import com.example.examsystem.entity.User;
import com.example.examsystem.service.ExamRecordService;
import com.example.examsystem.service.PaperService;
import com.example.examsystem.service.UserService;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.annotation.Resource;
import java.util.List;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Resource
    private UserService userService;

    @Resource
    private PaperService paperService;

    @Resource
    private ExamRecordService examRecordService;

    // 学生仪表板页面
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        // 获取当前登录用户
        UserDetails userDetails = (UserDetails) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = userDetails.getUsername();
        User user = userService.findByUsername(username);

        // 获取所有可用试卷
        List<Paper> allPapers = paperService.getAllPapers();

        // 获取用户的考试记录
        List<ExamRecord> examRecords = examRecordService.getExamRecordsByUserId(user.getId());

        // 获取用户的考试统计信息
        model.addAttribute("user", user);
        model.addAttribute("allPapers", allPapers);
        model.addAttribute("examRecords", examRecords);

        // 计算统计信息
        long totalExams = examRecords.size();
        long passedExams = examRecords.stream().filter(record -> record.getTotalScore() >= 60).count();
        double averageScore = examRecords.stream().mapToInt(ExamRecord::getTotalScore).average().orElse(0.0);

        model.addAttribute("totalExams", totalExams);
        model.addAttribute("passedExams", passedExams);
        model.addAttribute("averageScore", String.format("%.1f", averageScore));

        return "student/dashboard";
    }

    // 学生考试历史页面
    @GetMapping("/examHistory")
    public String examHistory(Model model) {
        // 获取当前登录用户
        UserDetails userDetails = (UserDetails) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = userDetails.getUsername();
        User user = userService.findByUsername(username);

        // 获取用户的考试记录
        List<ExamRecord> examRecords = examRecordService.getExamRecordsByUserId(user.getId());
        model.addAttribute("examRecords", examRecords);

        return "student/examHistory";
    }

    // 学生个人资料页面
    @GetMapping("/profile")
    public String profile(Model model) {
        // 获取当前登录用户
        UserDetails userDetails = (UserDetails) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = userDetails.getUsername();
        User user = userService.findByUsername(username);

        model.addAttribute("user", user);
        return "student/profile";
    }
}