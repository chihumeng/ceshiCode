<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑题目</title>
    <!-- 引入Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- 引入Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid p-4">
        <div class="card shadow-sm">
            <div class="card-header d-flex justify-content-between align-items-center bg-primary text-white">
                <h5 class="card-title mb-0">
                    <i class="fa fa-pencil me-2"></i>编辑题目
                </h5>
                <a href="${pageContext.request.contextPath}/admin/question/list" class="btn btn-light btn-sm">
                    <i class="fa fa-arrow-left me-1"></i>返回列表
                </a>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/admin/question/edit" method="post">
                    <input type="hidden" name="id" value="${question.id}">
                    <div class="mb-3">
                        <label for="content" class="form-label">题目内容</label>
                        <textarea class="form-control" id="content" name="content" rows="3" required placeholder="请输入题目内容">${question.content}</textarea>
                    </div>
                    <div class="mb-3">
                        <label for="categoryId" class="form-label">分类</label>
                        <select class="form-select" id="categoryId" name="categoryId" required>
                            <option value="">请选择分类</option>
                            <c:forEach var="category" items="${categories}">
                                <option value="${category.id}" ${question.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="type" class="form-label">题目类型</label>
                        <select class="form-select" id="type" name="type" required>
                            <option value="">请选择题目类型</option>
                            <option value="1" ${question.type == 1 ? 'selected' : ''}>单选题</option>
                            <option value="2" ${question.type == 2 ? 'selected' : ''}>多选题</option>
                            <option value="3" ${question.type == 3 ? 'selected' : ''}>判断题</option>
                            <option value="4" ${question.type == 4 ? 'selected' : ''}>填空题</option>
                            <option value="5" ${question.type == 5 ? 'selected' : ''}>简答题</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="difficulty" class="form-label">难度</label>
                        <select class="form-select" id="difficulty" name="difficulty" required>
                            <option value="">请选择难度</option>
                            <option value="1" ${question.difficulty == 1 ? 'selected' : ''}>简单</option>
                            <option value="2" ${question.difficulty == 2 ? 'selected' : ''}>中等</option>
                            <option value="3" ${question.difficulty == 3 ? 'selected' : ''}>困难</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="score" class="form-label">分值</label>
                        <input type="number" class="form-control" id="score" name="score" value="${question.score}" min="1" required placeholder="请输入分值">
                    </div>
                    <div class="mb-3">
                        <label for="optionA" class="form-label">选项A</label>
                        <input type="text" class="form-control" id="optionA" name="optionA" value="${question.optionA}" placeholder="请输入选项A">
                    </div>
                    <div class="mb-3">
                        <label for="optionB" class="form-label">选项B</label>
                        <input type="text" class="form-control" id="optionB" name="optionB" value="${question.optionB}" placeholder="请输入选项B">
                    </div>
                    <div class="mb-3">
                        <label for="optionC" class="form-label">选项C</label>
                        <input type="text" class="form-control" id="optionC" name="optionC" value="${question.optionC}" placeholder="请输入选项C">
                    </div>
                    <div class="mb-3">
                        <label for="optionD" class="form-label">选项D</label>
                        <input type="text" class="form-control" id="optionD" name="optionD" value="${question.optionD}" placeholder="请输入选项D">
                    </div>
                    <div class="mb-3">
                        <label for="answer" class="form-label">答案</label>
                        <textarea class="form-control" id="answer" name="answer" rows="2" required placeholder="请输入答案">${question.answer}</textarea>
                    </div>
                    <div class="mb-3">
                        <label for="analysis" class="form-label">解析</label>
                        <textarea class="form-control" id="analysis" name="analysis" rows="3" placeholder="请输入解析">${question.analysis}</textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">
                        <i class="fa fa-save me-1"></i>保存
                    </button>
                    <button type="reset" class="btn btn-secondary ms-2">
                        <i class="fa fa-refresh me-1"></i>重置
                    </button>
                </form>
            </div>
        </div>
    </div>

    <!-- 引入Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>