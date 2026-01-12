<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑分类</title>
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
                    <i class="fa fa-pencil me-2"></i>编辑分类
                </h5>
                <a href="${pageContext.request.contextPath}/admin/category/list" class="btn btn-light btn-sm">
                    <i class="fa fa-arrow-left me-1"></i>返回列表
                </a>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/admin/category/edit" method="post">
                    <input type="hidden" name="id" value="${category.id}">
                    <div class="mb-3">
                        <label for="name" class="form-label">分类名称</label>
                        <input type="text" class="form-control" id="name" name="name" value="${category.name}" required placeholder="请输入分类名称">
                    </div>
                    <div class="mb-3">
                        <label for="parentId" class="form-label">父分类</label>
                        <select class="form-select" id="parentId" name="parentId">
                            <option value="0" ${category.parentId == 0 ? 'selected' : ''}>根分类</option>
                            <c:forEach var="parent" items="${parentCategories}">
                                <option value="${parent.id}" ${category.parentId == parent.id ? 'selected' : ''}>${parent.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="sort" class="form-label">排序</label>
                        <input type="number" class="form-control" id="sort" name="sort" value="${category.sort}" placeholder="请输入排序值">
                    </div>
                    <div class="mb-3">
                        <label for="status" class="form-label">状态</label>
                        <select class="form-select" id="status" name="status">
                            <option value="1" ${category.status == 1 ? 'selected' : ''}>启用</option>
                            <option value="0" ${category.status == 0 ? 'selected' : ''}>禁用</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="description" class="form-label">描述</label>
                        <textarea class="form-control" id="description" name="description" rows="3" placeholder="请输入分类描述">${category.description}</textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">
                        <i class="fa fa-save me-1"></i>保存
                    </button>
                    <button type="button" class="btn btn-secondary ms-2" onclick="window.history.back()">
                        <i class="fa fa-arrow-left me-1"></i>取消
                    </button>
                </form>
            </div>
        </div>
    </div>

    <!-- 引入Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>