<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>编辑试卷 - 考试系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">编辑试卷</h1>
        <div class="card">
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/admin/paper/edit" method="post">
                    <input type="hidden" name="id" value="${paper.id}">
                    <div class="mb-3">
                        <label for="name" class="form-label">试卷名称</label>
                        <input type="text" class="form-control" id="name" name="name" value="${paper.name}" required>
                    </div>
                    <div class="mb-3">
                        <label for="description" class="form-label">试卷描述</label>
                        <textarea class="form-control" id="description" name="description" rows="3" required>${paper.description}</textarea>
                    </div>
                    <div class="mb-3">
                        <label for="totalScore" class="form-label">总分</label>
                        <input type="number" class="form-control" id="totalScore" name="totalScore" min="1" value="${paper.totalScore}" required>
                    </div>
                    <div class="mb-3">
                        <label for="examTime" class="form-label">考试时间(分钟)</label>
                        <input type="number" class="form-control" id="examTime" name="examTime" min="1" value="${paper.examTime}" required>
                    </div>
                    <button type="submit" class="btn btn-primary">保存</button>
                    <a href="${pageContext.request.contextPath}/admin/paper/list" class="btn btn-secondary">取消</a>
                </form>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>