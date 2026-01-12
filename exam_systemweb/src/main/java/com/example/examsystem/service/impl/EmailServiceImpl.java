package com.example.examsystem.service.impl;

import com.example.examsystem.service.EmailService;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import javax.mail.MessagingException;
import javax.mail.internet.MimeMessage;

/**
 * 邮件发送服务实现类
 */
@Service
public class EmailServiceImpl implements EmailService {

    @Resource
    private JavaMailSender javaMailSender;

    @Override
    public void sendSimpleEmail(String to, String subject, String content) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(to);
        message.setSubject(subject);
        message.setText(content);
        javaMailSender.send(message);
    }

    @Override
    public void sendHtmlEmail(String to, String subject, String htmlContent) {
        MimeMessage message = javaMailSender.createMimeMessage();
        try {
            MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
            helper.setTo(to);
            helper.setSubject(subject);
            helper.setText(htmlContent, true);
            javaMailSender.send(message);
        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void sendExamStartNotification(String to, String username, String paperName, String startTime) {
        String subject = "考试开始通知 - 考试系统";
        StringBuilder htmlContent = new StringBuilder();
        htmlContent.append("<html>")
                 .append("<body>")
                 .append("<h3>亲爱的 ").append(username).append(",</h3>")
                 .append("<p>您的考试即将开始，详情如下：</p>")
                 .append("<table border='1' cellspacing='0' cellpadding='5'>")
                 .append("<tr>")
                 .append("<td>试卷名称</td>")
                 .append("<td>").append(paperName).append("</td>")
                 .append("</tr>")
                 .append("<tr>")
                 .append("<td>开始时间</td>")
                 .append("<td>").append(startTime).append("</td>")
                 .append("</tr>")
                 .append("</table>")
                 .append("<p>请提前做好准备，准时参加考试！</p>")
                 .append("<p>考试系统团队</p>")
                 .append("</body>")
                 .append("</html>");
        sendHtmlEmail(to, subject, htmlContent.toString());
    }

    @Override
    public void sendExamResultNotification(String to, String username, String paperName, Integer score, Integer totalScore, boolean passStatus) {
        String subject = "考试结果通知 - 考试系统";
        String statusText = passStatus ? "通过" : "未通过";
        String statusColor = passStatus ? "#28a745" : "#dc3545";

        StringBuilder htmlContent = new StringBuilder();
        htmlContent.append("<html>")
                 .append("<body>")
                 .append("<h3>亲爱的 ").append(username).append(",</h3>")
                 .append("<p>您的考试已结束，结果如下：</p>")
                 .append("<table border='1' cellspacing='0' cellpadding='5'>")
                 .append("<tr>")
                 .append("<td>试卷名称</td>")
                 .append("<td>").append(paperName).append("</td>")
                 .append("</tr>")
                 .append("<tr>")
                 .append("<td>您的得分</td>")
                 .append("<td>").append(score).append("</td>")
                 .append("</tr>")
                 .append("<tr>")
                 .append("<td>总分</td>")
                 .append("<td>").append(totalScore).append("</td>")
                 .append("</tr>")
                 .append("<tr>")
                 .append("<td>考试状态</td>")
                 .append("<td style='color: ").append(statusColor).append("'><strong>").append(statusText).append("</strong></td>")
                 .append("</tr>")
                 .append("</table>")
                 .append("<p>感谢您参加本次考试！</p>")
                 .append("<p>考试系统团队</p>")
                 .append("</body>")
                 .append("</html>");
        sendHtmlEmail(to, subject, htmlContent.toString());
    }
}