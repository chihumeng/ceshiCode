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
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <style>
        .sidebar {
            height: 100vh;
            background-color: #2c3e50;
            color: white;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        }
        .sidebar a {
            color: #ecf0f1;
            text-decoration: none;
            transition: all 0.3s ease;
            border-radius: 4px;
        }
        .sidebar a:hover {
            background-color: #34495e;
            color: #ffffff;
            transform: translateX(5px);
        }
        .sidebar a.active {
            background-color: #3498db;
            color: white;
        }
        .sidebar .nav-link {
            padding: 0.75rem 1rem;
            margin: 0.25rem 0.5rem;
        }
        .sidebar .fw-bold {
            color: #bdc3c7;
            text-transform: uppercase;
            font-size: 0.8rem;
            letter-spacing: 0.5px;
        }
        .content {
            min-height: 100vh;
            background-color: #f8f9fa;
            padding: 20px;
        }
        .card {
            margin-bottom: 24px;
            transition: all 0.3s ease;
            border-radius: 8px;
        }
        
        /* 整体间距优化 */
        .mt-4 {
            margin-top: 1.5rem !important;
        }
        
        .mb-4 {
            margin-bottom: 1.5rem !important;
        }
        
        .p-4 {
            padding: 1.5rem !important;
        }
        
        .g-4 {
            gap: 1.5rem !important;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }
        /* 顶部导航栏样式 */
        .navbar {
            background-color: #ffffff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            border-bottom: 1px solid #e9ecef;
        }
        .navbar-brand {
            color: #2c3e50;
            font-weight: 700;
            font-size: 1.25rem;
        }
        .navbar-brand:hover {
            color: #3498db;
        }
        .navbar-nav .nav-link {
            color: #2c3e50;
            font-weight: 500;
        }
        .navbar-nav .nav-link:hover {
            color: #3498db;
        }
        .navbar-nav .nav-link.active {
            color: #3498db;
            font-weight: 600;
        }
        .navbar-text {
            color: #7f8c8d;
            font-size: 0.9rem;
        }
        
        /* 新增样式 */
        .border-l-4 {
            border-left-width: 4px;
        }
        
        .notification-item {
            border-left-style: solid;
            transition: all 0.3s ease;
        }
        
        .notification-item:hover {
            transform: translateX(5px);
        }
        
        .cursor-pointer {
            cursor: pointer;
        }
        
        .text-xs {
            font-size: 0.75rem;
        }
        
        .text-sm {
            font-size: 0.875rem;
        }
        
        /* 响应式调整 */
        @media (max-width: 768px) {
            .sidebar {
                height: auto;
                position: relative;
            }
            
            .content {
                margin-left: 0;
            }
            
            .row.g-4 > div {
                margin-bottom: 1rem;
            }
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
                    <!-- 动态菜单 -->
                    <c:forEach var="menu" items="${menus}">
                        <c:if test="${menu.path.isEmpty()}">
                            <!-- 主菜单 -->
                            <div class="fw-bold p-2 mt-2">
                                <i class="fa <c:if test='${menu.name == "首页"}'>fa-home</c:if><c:if test='${menu.name == "考试中心"}'>fa-file-text</c:if><c:if test='${menu.name == "题库管理"}'>fa-book</c:if><c:if test='${menu.name == "系统管理"}'>fa-cog</c:if> me-2"></i>
                                ${menu.name}
                            </div>
                            <!-- 子菜单 -->
                            <c:if test="${not empty menu.children}">
                                <div class="ms-3">
                                    <c:forEach var="subMenu" items="${menu.children}">
                                        <a class="nav-link p-2" href="${pageContext.request.contextPath}${subMenu.path}">
                                    <i class="fa <c:if test='${subMenu.name == "分类管理"}'>fa-list</c:if><c:if test='${subMenu.name == "题目管理"}'>fa-question-circle</c:if><c:if test='${subMenu.name == "试卷管理"}'>fa-file-pdf-o</c:if><c:if test='${subMenu.name == "用户管理"}'>fa-users</c:if> me-2"></i>
                                    ${subMenu.name}
                                </a>
                                    </c:forEach>
                                </div>
                            </c:if>
                        </c:if>
                        <c:if test="${not menu.path.isEmpty()}">
                            <!-- 一级菜单 -->
                            <a class="nav-link p-2" href="${pageContext.request.contextPath}${menu.path}">
                                <i class="fa <c:if test='${menu.name == "首页"}'>fa-home</c:if><c:if test='${menu.name == "考试中心"}'>fa-file-text</c:if><c:if test='${menu.name == "个人资料"}'>fa-user</c:if><c:if test='${menu.name == "退出登录"}'>fa-sign-out</c:if> me-2"></i>
                                ${menu.name}
                            </a>
                        </c:if>
                    </c:forEach>
                    
                    <!-- 固定菜单 -->
                    <div class="border-top mt-3 pt-2">
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/user/profile">
                            <i class="fa fa-user me-2"></i>个人资料
                        </a>
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/logout">
                            <i class="fa fa-sign-out me-2"></i>退出登录
                        </a>
                    </div>
                </nav>
            </div>
            
            <!-- 主内容区域 -->
            <div class="col-md-10 content p-4">
                <!-- 顶部导航栏 -->
                <nav class="navbar navbar-expand-lg navbar-light mb-4">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
                            <i class="fa fa-graduation-cap me-2"></i>计算机等级考试在线题库系统
                        </a>
                        <div class="collapse navbar-collapse">
                            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                                <li class="nav-item">
                                    <a class="nav-link active" aria-current="page" href="${pageContext.request.contextPath}/">
                                        <i class="fa fa-home me-1"></i>首页
                                    </a>
                                </li>
                            </ul>
                            <div class="d-flex align-items-center">
                                <div class="dropdown me-3">
                                    <button class="btn btn-outline-primary btn-sm dropdown-toggle" type="button" id="userDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                                        <i class="fa fa-user-circle-o me-1"></i><%= username %>
                                    </button>
                                    <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="userDropdown">
                                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/profile"><i class="fa fa-user me-2"></i>个人资料</a></li>
                                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/password"><i class="fa fa-key me-2"></i>修改密码</a></li>
                                        <li><hr class="dropdown-divider"></li>
                                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout"><i class="fa fa-sign-out me-2"></i>退出登录</a></li>
                                    </ul>
                                </div>
                                <span class="navbar-text">
                                    <i class="fa fa-clock-o me-1"></i><fmt:formatDate value="<%= new java.util.Date() %>" pattern="yyyy-MM-dd HH:mm:ss" />
                                </span>
                            </div>
                        </div>
                    </div>
                </nav>
                
                <!-- 统计卡片 -->
                <div class="row g-4">
                    <div class="col-md-3">
                        <div class="card h-100 border-primary shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">总题目数</h5>
                                    <div class="bg-primary bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-question-circle text-primary fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-primary fw-bold">1,286</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card h-100 border-success shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">试卷数量</h5>
                                    <div class="bg-success bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-file-text-o text-success fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-success fw-bold">48</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card h-100 border-warning shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">用户总数</h5>
                                    <div class="bg-warning bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-users text-warning fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-warning fw-bold">3,247</h2>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card h-100 border-info shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">今日考试</h5>
                                    <div class="bg-info bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-clock-o text-info fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-info fw-bold">156</h2>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- 最新动态 -->
                <div class="row mt-4 g-4">
                    <div class="col-md-6">
                        <div class="card shadow-sm">
                            <div class="card-header bg-white border-bottom-2 border-primary">
                                <h5 class="mb-0 text-primary">
                                    <i class="fa fa-lightbulb-o me-2"></i>最新题目
                                </h5>
                            </div>
                            <div class="card-body p-0">
                                <ul class="list-group list-group-flush">
                                    <li class="list-group-item border-0 p-4 hover:bg-light transition-all cursor-pointer">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div class="flex-grow-1">
                                                <h6 class="mb-1 text-dark fw-semibold">C语言程序设计 - 指针的使用</h6>
                                                <p class="text-sm text-muted mb-2">难度：中等 | 题型：选择题</p>
                                                <small class="text-muted">
                                                    <i class="fa fa-calendar-o me-1"></i>2026-01-07
                                                </small>
                                            </div>
                                            <span class="badge bg-primary bg-opacity-10 text-primary ms-3">
                                                <i class="fa fa-code"></i>
                                            </span>
                                        </div>
                                    </li>
                                    <li class="list-group-item border-0 p-4 hover:bg-light transition-all cursor-pointer">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div class="flex-grow-1">
                                                <h6 class="mb-1 text-dark fw-semibold">数据结构 - 链表操作</h6>
                                                <p class="text-sm text-muted mb-2">难度：较难 | 题型：填空题</p>
                                                <small class="text-muted">
                                                    <i class="fa fa-calendar-o me-1"></i>2026-01-06
                                                </small>
                                            </div>
                                            <span class="badge bg-secondary bg-opacity-10 text-secondary ms-3">
                                                <i class="fa fa-sitemap"></i>
                                            </span>
                                        </div>
                                    </li>
                                    <li class="list-group-item border-0 p-4 hover:bg-light transition-all cursor-pointer">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div class="flex-grow-1">
                                                <h6 class="mb-1 text-dark fw-semibold">数据库 - SQL查询优化</h6>
                                                <p class="text-sm text-muted mb-2">难度：中等 | 题型：简答题</p>
                                                <small class="text-muted">
                                                    <i class="fa fa-calendar-o me-1"></i>2026-01-05
                                                </small>
                                            </div>
                                            <span class="badge bg-success bg-opacity-10 text-success ms-3">
                                                <i class="fa fa-database"></i>
                                            </span>
                                        </div>
                                    </li>
                                    <li class="list-group-item border-0 p-4 hover:bg-light transition-all cursor-pointer">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div class="flex-grow-1">
                                                <h6 class="mb-1 text-dark fw-semibold">计算机网络 - TCP/IP协议</h6>
                                                <p class="text-sm text-muted mb-2">难度：容易 | 题型：选择题</p>
                                                <small class="text-muted">
                                                    <i class="fa fa-calendar-o me-1"></i>2026-01-04
                                                </small>
                                            </div>
                                            <span class="badge bg-info bg-opacity-10 text-info ms-3">
                                                <i class="fa fa-network-wired"></i>
                                            </span>
                                        </div>
                                    </li>
                                    <li class="list-group-item border-0 p-4 hover:bg-light transition-all cursor-pointer">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div class="flex-grow-1">
                                                <h6 class="mb-1 text-dark fw-semibold">操作系统 - 进程调度</h6>
                                                <p class="text-sm text-muted mb-2">难度：较难 | 题型：论述题</p>
                                                <small class="text-muted">
                                                    <i class="fa fa-calendar-o me-1"></i>2026-01-03
                                                </small>
                                            </div>
                                            <span class="badge bg-warning bg-opacity-10 text-warning ms-3">
                                                <i class="fa fa-cogs"></i>
                                            </span>
                                        </div>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card shadow-sm">
                            <div class="card-header bg-white border-bottom-2 border-info">
                                <h5 class="mb-0 text-info">
                                    <i class="fa fa-bullhorn me-2"></i>考试通知
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="notification-item mb-4 p-4 rounded-lg shadow-sm border-l-4 border-info bg-white hover:shadow-md transition-all">
                                    <div class="d-flex align-items-start">
                                        <div class="bg-info bg-opacity-10 p-3 rounded-circle me-4">
                                            <i class="fa fa-calendar-check-o text-info fa-lg"></i>
                                        </div>
                                        <div class="flex-grow-1">
                                            <div class="d-flex justify-content-between align-items-center mb-1">
                                                <h6 class="alert-heading text-dark fw-semibold">计算机二级考试报名通知</h6>
                                                <span class="badge bg-info bg-opacity-20 text-info text-xs">
                                                    <i class="fa fa-clock-o me-1"></i>今日
                                                </span>
                                            </div>
                                            <p class="text-muted mb-2">计算机二级考试将于2026年3月16日开始报名，请提前准备好相关材料！</p>
                                            <div class="d-flex justify-content-between">
                                                <small class="text-muted">
                                                    <i class="fa fa-user-o me-1"></i>系统管理员
                                                </small>
                                                <a href="#" class="text-info text-sm">
                                                    <i class="fa fa-arrow-right me-1"></i>查看详情
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="notification-item mb-4 p-4 rounded-lg shadow-sm border-l-4 border-warning bg-white hover:shadow-md transition-all">
                                    <div class="d-flex align-items-start">
                                        <div class="bg-warning bg-opacity-10 p-3 rounded-circle me-4">
                                            <i class="fa fa-file-text-o text-warning fa-lg"></i>
                                        </div>
                                        <div class="flex-grow-1">
                                            <div class="d-flex justify-content-between align-items-center mb-1">
                                                <h6 class="alert-heading text-dark fw-semibold">试卷更新通知</h6>
                                                <span class="badge bg-warning bg-opacity-20 text-warning text-xs">
                                                    <i class="fa fa-clock-o me-1"></i>昨天
                                                </span>
                                            </div>
                                            <p class="text-muted mb-2">数据库系统工程师考试试卷已更新，请各位考生注意查看最新版本！</p>
                                            <div class="d-flex justify-content-between">
                                                <small class="text-muted">
                                                    <i class="fa fa-user-o me-1"></i>考试管理组
                                                </small>
                                                <a href="#" class="text-warning text-sm">
                                                    <i class="fa fa-arrow-right me-1"></i>查看详情
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="notification-item p-4 rounded-lg shadow-sm border-l-4 border-success bg-white hover:shadow-md transition-all">
                                    <div class="d-flex align-items-start">
                                        <div class="bg-success bg-opacity-10 p-3 rounded-circle me-4">
                                            <i class="fa fa-plus-circle text-success fa-lg"></i>
                                        </div>
                                        <div class="flex-grow-1">
                                            <div class="d-flex justify-content-between align-items-center mb-1">
                                                <h6 class="alert-heading text-dark fw-semibold">新增题库通知</h6>
                                                <span class="badge bg-success bg-opacity-20 text-success text-xs">
                                                    <i class="fa fa-clock-o me-1"></i>3天前
                                                </span>
                                            </div>
                                            <p class="text-muted mb-2">新增C++程序设计专项练习题库，包含150道精选题目！</p>
                                            <div class="d-flex justify-content-between">
                                                <small class="text-muted">
                                                    <i class="fa fa-user-o me-1"></i>题库维护组
                                                </small>
                                                <a href="#" class="text-success text-sm">
                                                    <i class="fa fa-arrow-right me-1"></i>查看详情
                                                </a>
                                            </div>
                                        </div>
                                    </div>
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