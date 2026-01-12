<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>考试列表 - 计算机等级考试在线题库系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .sidebar {
            height: 100vh;
            background-color: #343a40;
            color: white;
        }
        .sidebar a {
            color: white;
            text-decoration: none;
        }
        .sidebar a:hover {
            background-color: #495057;
        }
        .content {
            min-height: 100vh;
            background-color: #f8f9fa;
        }
        .card {
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <% 
        // 获取当前用户认证信息
        org.springframework.security.core.Authentication auth = 
            org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication();
        boolean isTeacher = false;
        boolean isAdmin = false;
        String username = "";
        
        if (auth != null && auth.isAuthenticated()) {
            username = auth.getName();
            for (org.springframework.security.core.GrantedAuthority authority : auth.getAuthorities()) {
                if ("ROLE_TEACHER".equals(authority.getAuthority())) {
                    isTeacher = true;
                }
                if ("ROLE_ADMIN".equals(authority.getAuthority())) {
                    isAdmin = true;
                }
            }
        }
    %>
    
    <div class="container-fluid">
        <div class="row">
            <!-- 侧边栏导航 -->
            <div class="col-md-2 sidebar p-0">
                <div class="p-4 bg-dark">
                    <h4>考试系统</h4>
                </div>
                <nav class="nav flex-column p-2">
                    <a class="nav-link p-2" href="${pageContext.request.contextPath}/">首页</a>
                    <a class="nav-link active p-2" href="${pageContext.request.contextPath}/exam/list">考试中心</a>
                    
                    <!-- 教师/管理员可见 -->
                    <% if (isTeacher || isAdmin) { %>
                    <div>
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/question/list">题库管理</a>
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/category/list">分类管理</a>
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/paper/list">试卷管理</a>
                    </div>
                    <% } %>
                    
                    <!-- 管理员可见 -->
                    <% if (isAdmin) { %>
                    <div>
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/user/list">用户管理</a>
                    </div>
                    <% } %>
                    
                    <a class="nav-link p-2" href="${pageContext.request.contextPath}/user/profile">个人资料</a>
                    <a class="nav-link p-2" href="${pageContext.request.contextPath}/logout">退出登录</a>
                </nav>
            </div>
            
            <!-- 主内容区域 -->
            <div class="col-md-10 content p-4">
                <!-- 顶部导航栏 -->
                <nav class="navbar navbar-expand-lg navbar-light bg-light mb-4">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="${pageContext.request.contextPath}/">计算机等级考试在线题库系统</a>
                        <div class="collapse navbar-collapse">
                            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                                <li class="nav-item">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/">首页</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link active" aria-current="page" href="${pageContext.request.contextPath}/exam/list">考试中心</a>
                                </li>
                            </ul>
                            <div class="d-flex">
                                <span class="navbar-text me-3">欢迎，<%= username %></span>
                                <span class="navbar-text">
                                    <%= new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new java.util.Date()) %>
                                </span>
                            </div>
                        </div>
                    </div>
                </nav>
                
                <!-- 考试列表 -->
                <div class="card">
                    <div class="card-header">
                        <h5>可用考试列表</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-bordered table-striped">
                                <thead>
                                    <tr>
                                        <th>试卷名称</th>
                                        <th>描述</th>
                                        <th>题目数量</th>
                                        <th>总分</th>
                                        <th>考试时长(分钟)</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${papers}" var="paper">
                                        <tr>
                                            <td>${paper.name}</td>
                                            <td>${paper.description}</td>
                                            <td>${questionCountMap[paper.id]}</td>
                                            <td>${paper.totalScore}</td>
                                            <td>${paper.examTime}</td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/exam/start/${paper.id}" class="btn btn-primary btn-sm">开始考试</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                
                <!-- 我的考试记录 -->
                <div class="card mt-4">
                    <div class="card-header">
                        <h5>我的考试记录</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-bordered table-striped">
                                <thead>
                                    <tr>
                                        <th>试卷名称</th>
                                        <th>开始时间</th>
                                        <th>结束时间</th>
                                        <th>得分</th>
                                        <th>状态</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:if test="${empty examRecords}">
                                        <tr>
                                            <td colspan="5" class="text-center">暂无考试记录</td>
                                        </tr>
                                    </c:if>
                                    <c:forEach items="${examRecords}" var="record">
                                        <tr>
                                            <td>${record.paperName}</td>
                                            <td>${record.startTime}</td>
                                            <td>${record.endTime}</td>
                                            <td>${record.totalScore}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${record.status == 0}">进行中</c:when>
                                                    <c:when test="${record.status == 1}">已完成</c:when>
                                                    <c:otherwise>已过期</c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>