<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : '考试系统管理端'}</title>
    <!-- 网站图标 -->
    <link rel="icon" href="${pageContext.request.contextPath}/static/favicon.ico">

    <!-- 引入本地Bootstrap CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/bootstrap.min.css">

    <!-- 引入本地Font Awesome -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/font-awesome.min.css">

    <!-- 引入公共样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/common.css">
</head>
<body>


<!-- 页面容器 -->
<div class="page-container">
    <!-- 导航栏 -->
    <nav class="navbar">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/index">
                <i class="fa fa-graduation-cap"></i>考试系统管理端
            </a>
            <ul class="navbar-nav">
<%--                <li class="nav-item">--%>
<%--                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/index">--%>
<%--                        <i class="fa fa-home"></i>首页--%>
<%--                    </a>--%>
<%--                </li>--%>
<%--                <li class="nav-item">--%>
<%--                    <a class="nav-link" href="#" onclick="event.preventDefault(); document.getElementById('logoutForm').submit();">--%>
<%--                        <i class="fa fa-sign-out"></i>退出登录--%>
<%--                    </a>--%>
<%--                </li>--%>
            </ul>
        </div>
    </nav>

    <!-- 主内容区域 -->
    <div class="main-content">
        <!-- 侧边栏菜单 -->
        <aside class="sidebar">
            <div class="sidebar-header" style="height: 28px">

            </div>
            <div class="sidebar-header">
                功能45菜单
            </div>
            <ul class="sidebar-nav">
                <!-- 动态菜单加载 -->
                <c:if test="${not empty menus}">
                    <c:forEach var="menu" items="${menus}">
                        <c:if test="${empty menu.parentId || menu.parentId == 0}">
                            <li class="nav-group active">
                                <div class="nav-group-title">
                                    <i class="fa ${menu.icon || 'fa-file-text-o'} me-1"></i>${menu.name}
                                </div>
                                <ul>
                                    <c:forEach var="subMenu" items="${menus}">
                                        <c:if test="${subMenu.parentId == menu.id}">
                                            <li><a href="${pageContext.request.contextPath}${subMenu.path}" class="nav-link">
                                                    ${subMenu.name}
                                            </a></li>
                                        </c:if>
                                    </c:forEach>
                                </ul>
                            </li>
                        </c:if>
                    </c:forEach>
                </c:if>

                <!-- 静态菜单（当动态菜单加载失败时显示） -->

            </ul>
        </aside>

        <!-- 内容区域 -->
        <main class="content">