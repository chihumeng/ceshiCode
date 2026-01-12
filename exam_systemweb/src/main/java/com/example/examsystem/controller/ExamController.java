package com.example.examsystem.controller;

import com.example.examsystem.entity.AnswerRecord;
import com.example.examsystem.entity.ExamRecord;
import com.example.examsystem.entity.Paper;
import com.example.examsystem.entity.PaperQuestion;
import com.example.examsystem.entity.Question;
import com.example.examsystem.service.AnswerRecordService;
import com.example.examsystem.service.EmailService;
import com.example.examsystem.service.ExamRecordService;
import com.example.examsystem.service.PaperService;
import com.example.examsystem.service.QuestionService;
import com.example.examsystem.service.UserService;
import com.example.examsystem.entity.User;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/exam")
public class ExamController {

    @Resource
    private PaperService paperService;

    @Resource
    private ExamRecordService examRecordService;

    @Resource
    private QuestionService questionService;

    @Resource
    private AnswerRecordService answerRecordService;
    
    @Resource
    private UserService userService;
    
    @Resource
    private EmailService emailService;

    // 考试列表页面
    @GetMapping("/list")
    public String list(Model model) {
        List<Paper> papers = paperService.getAllPapers();
        
        // 获取当前登录用户ID
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = ((UserDetails) principal).getUsername();
        User user = userService.findByUsername(username);
        List<ExamRecord> examRecords = examRecordService.getExamRecordsByUserId(user.getId());
        
        // 计算每个试卷的题目数量
        Map<Long, Integer> questionCountMap = new HashMap<>();
        for (Paper paper : papers) {
            List<PaperQuestion> paperQuestions = paperService.getPaperQuestions(paper.getId());
            questionCountMap.put(paper.getId(), paperQuestions.size());
        }
        
        model.addAttribute("papers", papers);
        model.addAttribute("examRecords", examRecords);
        model.addAttribute("questionCountMap", questionCountMap);
        return "exam_list";
    }

    // 开始考试
    @GetMapping("/start/{paperId}")
    public String startExam(@PathVariable("paperId") Long paperId, Model model) {
        // 获取当前登录用户ID
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = ((UserDetails) principal).getUsername();
        User user = userService.findByUsername(username);
        Long userId = user.getId();
        
        // 开始考试，创建考试记录
        Long examRecordId = examRecordService.startExam(userId, paperId);
        
        // 获取试卷信息
        Paper paper = paperService.getById(paperId);
        
        // 获取试卷题目
        List<PaperQuestion> paperQuestions = paperService.getPaperQuestions(paperId);
        List<Question> questions = new ArrayList<>();
        for (PaperQuestion paperQuestion : paperQuestions) {
            Question question = questionService.getById(paperQuestion.getQuestionId());
            questions.add(question);
        }
        
        model.addAttribute("paper", paper);
        model.addAttribute("paperQuestions", paperQuestions);
        model.addAttribute("examRecordId", examRecordId);
        return "exam_exam";
    }

    // 提交考试
    @PostMapping("/submit")
    public String submitExam(@RequestParam("examRecordId") Long examRecordId,
                            @RequestParam("paperId") Long paperId,
                            @RequestParam Map<String, String> answers) {
        // 获取试卷题目
        List<PaperQuestion> paperQuestions = paperService.getPaperQuestions(paperId);
        
        // 计算总分和答题记录
        int totalScore = 0;
        List<AnswerRecord> answerRecords = new ArrayList<>();
        
        for (PaperQuestion paperQuestion : paperQuestions) {
            Long questionId = paperQuestion.getQuestionId();
            String userAnswer = answers.get("question_" + questionId);
            
            // 获取题目正确答案
            Question question = questionService.getById(questionId);
            String correctAnswer = question.getAnswer();
            
            // 判断是否正确
            int isCorrect = correctAnswer.equalsIgnoreCase(userAnswer) ? 1 : 0;
            int score = isCorrect * (int) paperQuestion.getScore().doubleValue();
            totalScore += score;
            
            // 创建答题记录
            AnswerRecord answerRecord = new AnswerRecord();
            answerRecord.setExamRecordId(examRecordId);
            answerRecord.setQuestionId(questionId);
            answerRecord.setUserAnswer(userAnswer);
            answerRecord.setCorrect(isCorrect);
            answerRecord.setScore(score);
            answerRecords.add(answerRecord);
        }
        
        // 保存答题记录
        answerRecordService.saveBatchAnswerRecords(answerRecords);
        
        // 提交考试
        examRecordService.submitExam(examRecordId, totalScore);
        
        // 获取用户信息，发送考试结果邮件通知
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = ((UserDetails) principal).getUsername();
        User user = userService.findByUsername(username);
        Paper paper = paperService.getById(paperId);
        
        // 如果用户有邮箱，则发送考试结果通知
        if (user.getEmail() != null && !user.getEmail().isEmpty()) {
            boolean passStatus = totalScore >= 60; // 假设60分为及格分数
            emailService.sendExamResultNotification(
                user.getEmail(),
                user.getUsername(),
                paper.getName(),
                totalScore,
                (int) paper.getTotalScore().doubleValue(),
                passStatus
            );
        }
        
        return "redirect:/exam/result/" + examRecordId;
    }

    // 考试结果页面
    @GetMapping("/result/{examRecordId}")
    public String examResult(@PathVariable("examRecordId") Long examRecordId, Model model) {
        // 获取考试记录
        ExamRecord examRecord = examRecordService.getExamRecordById(examRecordId);
        
        // 获取试卷信息
        Paper paper = paperService.getById(examRecord.getPaperId());
        
        // 获取答题记录
        List<AnswerRecord> answerRecords = answerRecordService.getAnswerRecordsByExamRecordId(examRecordId);
        
        // 获取试卷题目
        List<PaperQuestion> paperQuestions = paperService.getPaperQuestions(examRecord.getPaperId());
        // 将题目与答题记录关联
        for (PaperQuestion paperQuestion : paperQuestions) {
            paperQuestion.setQuestion(questionService.getById(paperQuestion.getQuestionId()));
        }
        
        model.addAttribute("examRecord", examRecord);
        model.addAttribute("paper", paper);
        model.addAttribute("paperQuestions", paperQuestions);
        model.addAttribute("answerRecords", answerRecords);
        
        // 将答题记录转换为Map，方便在模板中查找
        Map<Long, AnswerRecord> answerRecordMap = new HashMap<>();
        for (AnswerRecord record : answerRecords) {
            answerRecordMap.put(record.getQuestionId(), record);
        }
        model.addAttribute("answerRecordMap", answerRecordMap);
        
        return "exam_result";
    }

    // 我的考试记录页面
    @GetMapping("/records")
    public String myRecords(Model model) {
        // 重定向到考试列表，因为考试列表中已经包含了考试记录
        return "redirect:/exam/list";
    }
}
