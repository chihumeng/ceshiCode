<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>考试 - 计算机等级考试在线题库系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .exam-container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
        }
        .question-card {
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .question-header {
            background-color: #f1f3f5;
            padding: 15px;
            border-bottom: 1px solid #dee2e6;
        }
        .question-content {
            padding: 20px;
        }
        .option-list {
            list-style-type: none;
            padding: 0;
        }
        .option-list li {
            margin-bottom: 10px;
        }
        .option-list label {
            cursor: pointer;
            padding: 8px 12px;
            border-radius: 4px;
            transition: background-color 0.2s;
        }
        .option-list label:hover {
            background-color: #e9ecef;
        }
        .timer {
            background-color: #dc3545;
            color: white;
            padding: 10px 20px;
            border-radius: 4px;
            font-size: 1.2rem;
            font-weight: bold;
            display: inline-block;
        }
        .submit-btn {
            width: 200px;
        }
    </style>
</head>
<body>
    <div class="container exam-container">
        <div class="row justify-content-between align-items-center mb-4">
            <div class="col">
                <h2>${paper.name}</h2>
                <p class="text-muted">${paper.description}</p>
            </div>
            <div class="col text-end">
                <div class="timer" id="timer">剩余时间: 00:00:00</div>
            </div>
        </div>
        
        <form action="${pageContext.request.contextPath}/exam/submit" method="post">
            <input type="hidden" name="examRecordId" value="${examRecordId}">
            <input type="hidden" name="paperId" value="${paper.id}">
            
            <c:forEach items="${paperQuestions}" var="pq" varStatus="status">
                <div class="card question-card">
                    <div class="question-header">
                        <div class="row justify-content-between align-items-center">
                            <div class="col">
                                <h5>第 ${status.index + 1} 题</h5>
                            </div>
                            <div class="col text-end">
                                <span class="badge bg-primary">${pq.score} 分</span>
                            </div>
                        </div>
                    </div>
                    <div class="question-content">
                        <h6>${pq.question.title}</h6>
                        <p>${pq.question.content}</p>
                        
                        <c:if test="${not empty pq.question.options}">
                            <ul class="option-list">
                                <c:set var="options" value="${fn:split(pq.question.options, '|')}"/>
                                <c:set var="optionLabels" value="${fn:split('A|B|C|D|E|F', '|')}"/>
                                <c:forEach items="${options}" var="option" varStatus="optStatus">
                                    <li>
                                        <input type="radio" id="option_${pq.questionId}_${optStatus.index}" 
                                               name="question_${pq.questionId}" 
                                               value="${optionLabels[optStatus.index]}">
                                        <label for="option_${pq.questionId}_${optStatus.index}">
                                            ${optionLabels[optStatus.index]}: ${option}
                                        </label>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:if>
                        
                        <c:if test="${pq.question.type == '主观题'}">
                            <div class="mb-3">
                                <label for="question_${pq.questionId}" class="form-label">答案：</label>
                                <textarea class="form-control" id="question_${pq.questionId}" 
                                          name="question_${pq.questionId}" rows="4"></textarea>
                            </div>
                        </c:if>
                    </div>
                </div>
            </c:forEach>
            
            <div class="text-center mt-5">
                <button type="submit" class="btn btn-primary submit-btn">提交考试</button>
            </div>
        </form>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // 考试倒计时功能
        window.onload = function() {
            // 从Paper对象获取考试时长（分钟），默认120分钟
            var examTime = ${paper.examTime != null ? paper.examTime : 120};
            var totalSeconds = examTime * 60;
            var timerElement = document.getElementById('timer');
            
            var timer = setInterval(function() {
                totalSeconds--;
                
                var hours = Math.floor(totalSeconds / 3600);
                var minutes = Math.floor((totalSeconds % 3600) / 60);
                var seconds = totalSeconds % 60;
                
                // 格式化时间显示
                var timeString = ('0' + hours).slice(-2) + ':' + 
                                ('0' + minutes).slice(-2) + ':' + 
                                ('0' + seconds).slice(-2);
                
                timerElement.textContent = '剩余时间: ' + timeString;
                
                // 时间到自动提交
                if (totalSeconds <= 0) {
                    clearInterval(timer);
                    alert('考试时间已到，自动提交');
                    document.forms[0].submit();
                }
            }, 1000);
        };
    </script>
</body>
</html>