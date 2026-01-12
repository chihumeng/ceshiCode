<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>试卷考试记录 - 考试系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">试卷考试记录</h1>
        
        <!-- 试卷基本信息 -->
        <div class="card mb-4">
            <div class="card-body">
                <h5 class="card-title">${paper.name}</h5>
                <p class="card-text">${paper.description}</p>
                <div class="row">
                    <div class="col-md-3">
                        <strong>总分:</strong> ${paper.totalScore}分
                    </div>
                    <div class="col-md-3">
                        <strong>考试时间:</strong> ${paper.examTime}分钟
                    </div>
                    <div class="col-md-3">
                        <strong>参与人数:</strong> ${paperStats.totalParticipants}
                    </div>
                    <div class="col-md-3">
                        <strong>及格率:</strong> ${paperStats.passRate}%
                    </div>
                </div>
                <div class="row mt-3">
                    <div class="col-md-3">
                        <strong>平均分:</strong> ${paperStats.averageScore}
                    </div>
                    <div class="col-md-3">
                        <strong>最高分:</strong> ${paperStats.highestScore}
                    </div>
                    <div class="col-md-3">
                        <strong>最低分:</strong> ${paperStats.lowestScore}
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 考试记录列表 -->
        <div class="card">
            <div class="card-body">
                <h5 class="card-title mb-4">考试记录</h5>
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>考试ID</th>
                            <th>用户ID</th>
                            <th>开始时间</th>
                            <th>结束时间</th>
                            <th>得分</th>
                            <th>状态</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${examRecords}" var="record">
                            <tr>
                                <td>${record.id}</td>
                                <td>${record.userId}</td>
                                <td>${record.startTime}</td>
                                <td>${record.endTime}</td>
                                <td>${record.totalScore}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${record.status == 1}">进行中</c:when>
                                        <c:when test="${record.status == 2}">已完成</c:when>
                                        <c:otherwise>未开始</c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
        
        <div class="mt-4">
            <a href="/admin/statistics" class="btn btn-secondary">返回统计首页</a>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>