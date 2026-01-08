<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>考试结果</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Microsoft YaHei', sans-serif;
        }
        .result-container {
            max-width: 900px;
            margin: 50px auto;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }
        .result-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e9ecef;
        }
        .result-header h1 {
            color: #343a40;
            margin-bottom: 10px;
        }
        .score-info {
            display: flex;
            justify-content: space-between;
            margin-bottom: 30px;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
        }
        .score-item {
            text-align: center;
        }
        .score-item h3 {
            margin-bottom: 5px;
            color: #6c757d;
            font-size: 1.2rem;
        }
        .score-item p {
            font-size: 1.8rem;
            font-weight: bold;
        }
        .score-item .total-score {
            color: #28a745;
        }
        .score-item .max-score {
            color: #6c757d;
        }
        .question-card {
            margin-bottom: 25px;
            border: 1px solid #e9ecef;
            border-radius: 8px;
            overflow: hidden;
        }
        .question-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 20px;
            background-color: #f8f9fa;
            border-bottom: 1px solid #e9ecef;
        }
        .question-header h5 {
            margin: 0;
            color: #343a40;
        }
        .question-content {
            padding: 20px;
        }
        .question-content h6 {
            margin-bottom: 15px;
            color: #495057;
        }
        .option-list {
            list-style: none;
            padding: 0;
            margin-bottom: 15px;
        }
        .option-list li {
            margin-bottom: 8px;
            padding: 8px 12px;
            border-radius: 4px;
            background-color: #f8f9fa;
        }
        .answer-info {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e9ecef;
        }
        .answer-item {
            flex: 1;
            min-width: 250px;
        }
        .answer-item h6 {
            margin-bottom: 5px;
            color: #6c757d;
            font-size: 0.9rem;
        }
        .answer-item p {
            margin: 0;
            font-weight: bold;
        }
        .correct-answer {
            color: #28a745;
        }
        .user-answer {
            color: #007bff;
        }
        .result-status {
            color: #dc3545;
        }
        .result-status.correct {
            color: #28a745;
        }
        .btn-back {
            margin-top: 30px;
            display: flex;
            justify-content: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="result-container">
            <div class="result-header">
                <h1>考试结果</h1>
                <p class="text-muted">${paper.name}</p>
            </div>
            
            <div class="score-info">
                <div class="score-item">
                    <h3>考试得分</h3>
                    <p class="total-score">${examRecord.score} 分</p>
                </div>
                <div class="score-item">
                    <h3>总分</h3>
                    <p class="max-score">${paper.totalScore} 分</p>
                </div>
                <div class="score-item">
                    <h3>考试时间</h3>
                    <p class="text-muted">${examRecord.createTime}</p>
                </div>
            </div>
            
            <h3>答题详情</h3>
            <hr>
            
            <c:forEach items="${paperQuestions}" var="pq" varStatus="status">
                <c:set var="answerRecord" value="${answerRecordMap[pq.questionId]}"/>
                <div class="question-card">
                    <div class="question-header">
                        <h5>第 ${status.index + 1} 题 (${pq.score} 分)</h5>
                        <span class="badge bg-${answerRecord.correct == 1 ? 'success' : 'danger'}">
                            ${answerRecord.correct == 1 ? '正确' : '错误'}
                        </span>
                    </div>
                    <div class="question-content">
                        <h6>${pq.question.title}</h6>
                        
                        <c:if test="${not empty pq.question.options}">
                            <ul class="option-list">
                                <c:set var="options" value="${fn:split(pq.question.options, '|')}"/>
                                <c:set var="optionLabels" value="['A', 'B', 'C', 'D', 'E', 'F']"/>
                                <c:forEach items="${options}" var="option" varStatus="optStatus">
                                    <li>
                                        ${optionLabels[optStatus.index]}: ${option}
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:if>
                        
                        <div class="answer-info">
                            <div class="answer-item">
                                <h6>正确答案</h6>
                                <p class="correct-answer">${pq.question.answer}</p>
                            </div>
                            <div class="answer-item">
                                <h6>您的答案</h6>
                                <p class="user-answer">${answerRecord.userAnswer}</p>
                            </div>
                            <div class="answer-item">
                                <h6>得分</h6>
                                <p class="result-status ${answerRecord.correct == 1 ? 'correct' : ''}">
                                    ${answerRecord.score} 分
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
            
            <div class="btn-back">
                <a href="/exam_system/exam/list" class="btn btn-primary">返回考试列表</a>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>