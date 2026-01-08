<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="org.springframework.security.core.context.SecurityContextHolder" %>
<%@ page import="org.springframework.security.core.Authentication" %>
<%@ page import="org.springframework.security.core.GrantedAuthority" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>首页 - 计算机等级考试在线题库系统</title>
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
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        boolean isTeacher = false;
        boolean isAdmin = false;
        String username = "";
        
        if (auth != null && auth.isAuthenticated()) {
            username = auth.getName();
            for (GrantedAuthority authority : auth.getAuthorities()) {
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
                    <a class="nav-link active p-2" href="#">首页</a>
                    <a class="nav-link p-2" href="${pageContext.request.contextPath}/exam/list">考试中心</a>
                    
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
                        <a class="navbar-brand" href="#">计算机等级考试在线题库系统</a>
                        <div class="collapse navbar-collapse">
                            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                                <li class="nav-item">
                                    <a class="nav-link active" aria-current="page" href="#">首页</a>
                                </li>
                            </ul>
                            <div class="d-flex">
                                <span class="navbar-text me-3">欢迎，<%= username %></span>
                                <span class="navbar-text">
                                    <fmt:formatDate value="<%= new java.util.Date() %>" pattern="yyyy-MM-dd HH:mm:ss" />
                                </span>
                            </div>
                        </div>
                    </div>
                </nav>
                
                <!-- 统计卡片 -->
                <div class="row">
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">总题目数</h5>
                                <h2 class="card-text text-primary">1,286</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">试卷数量</h5>
                                <h2 class="card-text text-success">48</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">用户总数</h5>
                                <h2 class="card-text text-warning">3,247</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">今日考试</h5>
                                <h2 class="card-text text-info">156</h2>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- 最新动态 -->
                <div class="row mt-4">
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header">
                                <h5>最新题目</h5>
                            </div>
                            <div class="card-body">
                                <ul class="list-group list-group-flush">
                                    <li class="list-group-item">C语言程序设计 - 指针的使用 (2026-01-07)</li>
                                    <li class="list-group-item">数据结构 - 链表操作 (2026-01-06)</li>
                                    <li class="list-group-item">数据库 - SQL查询优化 (2026-01-05)</li>
                                    <li class="list-group-item">计算机网络 - TCP/IP协议 (2026-01-04)</li>
                                    <li class="list-group-item">操作系统 - 进程调度 (2026-01-03)</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header">
                                <h5>考试通知</h5>
                            </div>
                            <div class="card-body">
                                <div class="alert alert-info" role="alert">
                                    计算机二级考试将于2026年3月16日开始报名，请提前准备！
                                </div>
                                <div class="alert alert-warning" role="alert">
                                    数据库系统工程师考试试卷已更新，请各位考生注意查看！
                                </div>
                                <div class="alert alert-success" role="alert">
                                    新增C++程序设计专项练习题库，欢迎使用！
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>