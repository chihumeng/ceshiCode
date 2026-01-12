package com.example.examsystem.service;

/**
 * 邮件发送服务接口
 */
public interface EmailService {
    
    /**
     * 发送简单文本邮件
     * @param to 收件人邮箱
     * @param subject 邮件主题
     * @param content 邮件内容
     */
    void sendSimpleEmail(String to, String subject, String content);
    
    /**
     * 发送HTML格式邮件
     * @param to 收件人邮箱
     * @param subject 邮件主题
     * @param htmlContent HTML格式的邮件内容
     */
    void sendHtmlEmail(String to, String subject, String htmlContent);
    
    /**
     * 发送考试开始通知
     * @param to 收件人邮箱
     * @param username 用户名
     * @param paperName 试卷名称
     * @param startTime 开始时间
     */
    void sendExamStartNotification(String to, String username, String paperName, String startTime);
    
    /**
     * 发送考试结果通知
     * @param to 收件人邮箱
     * @param username 用户名
     * @param paperName 试卷名称
     * @param score 得分
     * @param totalScore 总分
     * @param passStatus 是否通过
     */
    void sendExamResultNotification(String to, String username, String paperName, Integer score, Integer totalScore, boolean passStatus);
}