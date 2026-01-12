<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="org.springframework.security.core.Authentication" %>
<%@ page import="org.springframework.security.core.GrantedAuthority" %>
<%@ page import="org.springframework.security.core.context.SecurityContextHolder" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>首页 - 计算机等级考试在线题库系统</title>
    <jsp:include page="/WEB-INF/views/common/header.jsp">
        <jsp:param name="pageTitle" value="首页 - 计算机等级考试在线题库系统" />
    </jsp:include>
    <style>
        .sidebar {
            height: 100vh;
            width: 250px;
            background-color: #212529;
            color: white;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            position: fixed;
            top: 0;
            left: 0;
            z-index: 1000;
            overflow-y: auto;
        }
        .sidebar a {
            color: #ecf0f1;
            text-decoration: none;
            transition: all 0.3s ease;
            border-radius: 4px;
        }
        .sidebar a:hover {
            background-color: #8b5cf6;
            color: #ffffff;
            transform: translateX(5px);
        }
        .sidebar a.active {
            background-color: #8b5cf6;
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
            padding: 80px 20px 20px 20px;
            margin-left: 250px;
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
            background-color: #8b5cf6;
            box-shadow: 0 2px 10px rgba(139, 92, 246, 0.3);
            border-bottom: 1px solid #8b5cf6;
        }
        .navbar-brand {
            color: #ffffff;
            font-weight: 700;
            font-size: 1.25rem;
        }
        .navbar-brand:hover {
            color: #e0e7ff;
        }
        .navbar-nav .nav-link {
            color: #ffffff;
            font-weight: 500;
        }
        .navbar-nav .nav-link:hover {
            color: #e0e7ff;
        }
        .navbar-nav .nav-link.active {
            color: #e0e7ff;
            font-weight: 600;
        }
        .navbar-text {
            color: #e0e7ff;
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
        
        /* 紫色主题颜色定义 */
        .bg-purple { background-color: #8b5cf6; }
        .text-purple { color: #8b5cf6; }
        .border-purple { border-color: #8b5cf6; }
        .bg-indigo { background-color: #6366f1; }
        .text-indigo { color: #6366f1; }
        .border-indigo { border-color: #6366f1; }
        .bg-pink { background-color: #ec4899; }
        .text-pink { color: #ec4899; }
        .border-pink { border-color: #ec4899; }
        .bg-teal { background-color: #14b8a6; }
        .text-teal { color: #14b8a6; }
        .border-teal { border-color: #14b8a6; }
        
        /* 响应式调整 */
        @media (max-width: 768px) {
            .sidebar {
                height: auto;
                width: 100%;
                position: relative;
            }
            
            .content {
                margin-left: 0;
                padding: 10px;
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
                    <c:if test="${not empty menus}">
                        <c:forEach var="menu" items="${menus}">
                            <c:set var="menuPath" value="${menu.path}" />
                            <c:set var="menuName" value="${menu.name}" />
                            <c:set var="hasChildren" value="${not empty menu.children}" />
                            
                            <c:if test="${empty menuPath}">
                                <!-- 主菜单 -->
                                <div class="fw-bold p-2 mt-2 cursor-pointer" onclick="toggleMenu(this)">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <i class="fa me-2">
                                                <c:if test='${menuName == "首页"}'>1</c:if>
                                                <c:if test='${menuName == "考试中心"}'>2</c:if>
                                                <c:if test='${menuName == "题库管理"}'>3</c:if>
                                                <c:if test='${menuName == "系统管理"}'>4</c:if>
                                            </i>
                                            ${menuName}
                                        </div>
                                        <c:if test="${hasChildren}">
                                            <i class="fa fa-angle-down text-xs"></i>
                                        </c:if>
                                    </div>
                                </div>
                                <!-- 子菜单 -->
                                <c:if test="${hasChildren}">
                                    <div class="ms-3 sub-menu" id="submenu-${menu.id}">
                                        <c:forEach var="subMenu" items="${menu.children}">
                                            <c:set var="subMenuPath" value="${subMenu.path}" />
                                            <c:set var="subMenuName" value="${subMenu.name}" />
                                            <a class="nav-link p-2" href="${pageContext.request.contextPath}${subMenuPath}">
                                                <i class="fa me-2">
                                                    <c:if test='${subMenuName == "分类管理"}'>1</c:if>
                                                    <c:if test='${subMenuName == "题目管理"}'>2</c:if>
                                                    <c:if test='${subMenuName == "试卷管理"}'>3</c:if>
                                                    <c:if test='${subMenuName == "用户管理"}'>4</c:if>
                                                </i>
                                                ${subMenuName}
                                            </a>
                                        </c:forEach>
                                    </div>
                                </c:if>
                            </c:if>
                            <c:if test="${not empty menuPath}">
                                <!-- 一级菜单 -->
                                <a class="nav-link p-2" href="${pageContext.request.contextPath}${menuPath}">
                                    <i class="fa me-2">
                                        <c:if test='${menuName == "首页"}'>5</c:if>
                                        <c:if test='${menuName == "考试中心"}'>6</c:if>
                                        <c:if test='${menuName == "个人资料"}'>7</c:if>
                                        <c:if test='${menuName == "退出登录"}'>8</c:if>
                                    </i>
                                    ${menuName}
                                </a>
                            </c:if>
                        </c:forEach>
                    </c:if>
                    
                    <!-- 代码生成菜单 -->
                    <div class="fw-bold p-2 mt-2">
                        <i class="fa fa-code me-2"></i>
                        代码生成
                    </div>
                    <div class="ms-3">
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/code/generate">
                            <i class="fa fa-magic me-2"></i>自动生成代码
                        </a>
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/code/template">
                            <i class="fa fa-file-code-o me-2"></i>模板管理
                        </a>
                        <a class="nav-link p-2" href="${pageContext.request.contextPath}/code/history">
                            <i class="fa fa-history me-2"></i>生成历史
                        </a>
                    </div>
                    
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
                <nav class="navbar navbar-expand-lg navbar-light fixed-top mb-4">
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
                                <li class="nav-item">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/code/generate">
                                        <i class="fa fa-code me-1"></i>代码生成
                                    </a>
                                </li>
                            </ul>
                            <div class="d-flex align-items-center">
                                <div class="dropdown me-3">
                                    <button class="btn btn-outline-light btn-sm dropdown-toggle" type="button" id="userDropdown" data-bs-toggle="dropdown" aria-expanded="false">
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
                
                <!-- 代码生成统计卡片 -->
                <div class="row g-4 mt-4">
                    <div class="col-md-3">
                        <div class="card h-100 border-purple shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">已生成代码</h5>
                                    <div class="bg-purple bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-code text-purple fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-purple fw-bold">527</h2>
                                <p class="card-text text-sm text-muted mt-2">个文件</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card h-100 border-indigo shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">生成模板</h5>
                                    <div class="bg-indigo bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-file-code-o text-indigo fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-indigo fw-bold">8</h2>
                                <p class="card-text text-sm text-muted mt-2">套模板</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card h-100 border-pink shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">今日生成</h5>
                                    <div class="bg-pink bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-magic text-pink fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-pink fw-bold">12</h2>
                                <p class="card-text text-sm text-muted mt-2">次生成</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card h-100 border-teal shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="card-title text-muted">生成历史</h5>
                                    <div class="bg-teal bg-opacity-10 p-3 rounded-circle">
                                        <i class="fa fa-history text-teal fa-2x"></i>
                                    </div>
                                </div>
                                <h2 class="card-text text-teal fw-bold">186</h2>
                                <p class="card-text text-sm text-muted mt-2">条记录</p>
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
    <script>
        // 菜单折叠功能
        function toggleMenu(menuElement) {
            const subMenu = menuElement.nextElementSibling;
            const icon = menuElement.querySelector('.fa-angle-down');
            
            if (subMenu && subMenu.classList.contains('sub-menu')) {
                if (subMenu.style.display === 'none' || subMenu.style.display === '') {
                    subMenu.style.display = 'block';
                    if (icon) {
                        icon.classList.remove('fa-angle-up');
                        icon.classList.add('fa-angle-down');
                    }
                } else {
                    subMenu.style.display = 'none';
                    if (icon) {
                        icon.classList.remove('fa-angle-down');
                        icon.classList.add('fa-angle-up');
                    }
                }
            }
        }
        
        // 初始化菜单状态
        document.addEventListener('DOMContentLoaded', function() {
            // 默认展开第一个菜单
            const firstMenu = document.querySelector('.fw-bold.cursor-pointer');
            if (firstMenu) {
                toggleMenu(firstMenu);
            }
        });
    </script>
</body>
</html>