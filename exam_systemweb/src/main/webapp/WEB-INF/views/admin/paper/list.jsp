<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>试卷管理 - 考试系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">试卷管理</h1>
        <div class="mb-3">
            <a href="/admin/paper/add" class="btn btn-primary">添加试卷</a>
            <a href="/admin/paper/autoGenerate" class="btn btn-success ms-2">随机组卷</a>
        </div>
        <div class="card">
            <div class="card-body">
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>试卷名称</th>
                            <th>描述</th>
                            <th>总分</th>
                            <th>考试时间(分钟)</th>
                            <th>创建时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${papers}" var="paper">
                            <tr>
                                <td>${paper.id}</td>
                                <td>${paper.name}</td>
                                <td>${paper.description}</td>
                                <td>${paper.totalScore}</td>
                                <td>${paper.examTime}</td>
                                <td>${paper.createTime}</td>
                                <td>
                                    <a href="/admin/paper/edit/${paper.id}" class="btn btn-sm btn-primary">编辑</a>
                                    <a href="/admin/paper/delete/${paper.id}" class="btn btn-sm btn-danger" onclick="return confirm('确定要删除该试卷吗？');">删除</a>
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