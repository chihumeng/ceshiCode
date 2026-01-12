<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>考试结果统计 - 考试系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">考试结果统计分析</h1>
        <div class="card">
            <div class="card-body">
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>试卷名称</th>
                            <th>参与人数</th>
                            <th>平均分</th>
                            <th>最高分</th>
                            <th>最低分</th>
                            <th>及格率</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${statistics}" var="stat">
                            <tr>
                                <td>${stat.paperName}</td>
                                <td>${stat.totalParticipants}</td>
                                <td>${stat.averageScore}</td>
                                <td>${stat.highestScore}</td>
                                <td>${stat.lowestScore}</td>
                                <td>${stat.passRate}%</td>
                                <td>
                                    <a href="/admin/statistics/paper/${stat.paperId}" class="btn btn-sm btn-primary">查看详情</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>