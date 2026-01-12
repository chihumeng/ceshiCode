<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin菜单检查</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .container {
            margin-top: 30px;
        }
        .menu-tree {
            margin-top: 20px;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 8px;
        }
        .menu-item {
            margin: 5px 0;
        }
        .sub-menu {
            margin-left: 20px;
        }
        .menu-path {
            color: #6c757d;
            font-size: 0.8em;
        }
        .menu-roles {
            color: #28a745;
            font-size: 0.8em;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Admin菜单检查</h1>
        
        <div class="alert alert-info">
            <p><strong>角色:</strong> ${role}</p>
            <p><strong>该角色可访问菜单数量:</strong> ${menuCount}</p>
            <p><strong>系统中所有菜单数量:</strong> ${allMenuCount}</p>
        </div>
        
        <div class="menu-tree">
            <h3>Admin角色可访问的菜单树</h3>
            <c:if test="${empty menus}">
                <div class="alert alert-warning">
                    该角色没有可访问的菜单！
                </div>
            </c:if>
            <c:forEach items="${menus}" var="menu">
                <div class="menu-item">
                    <strong>${menu.name}</strong> 
                    <span class="menu-path">(${menu.path})</span>
                    <span class="menu-roles">[${menu.roles}]</span>
                    
                    <c:if test="${not empty menu.children}">
                        <div class="sub-menu">
                            <c:forEach items="${menu.children}" var="child">
                                <div class="menu-item">
                                    - ${child.name} 
                                    <span class="menu-path">(${child.path})</span>
                                    <span class="menu-roles">[${child.roles}]</span>
                                </div>
                            </c:forEach>
                        </div>
                    </c:if>
                </div>
            </c:forEach>
        </div>
        
        <div class="menu-tree mt-5">
            <h3>系统中所有菜单</h3>
            <c:forEach items="${allMenus}" var="menu">
                <div class="menu-item">
                    ${menu.name} 
                    <span class="menu-path">(${menu.path})</span>
                    <span class="menu-roles">[${menu.roles}]</span>
                    <span class="menu-status">状态: ${menu.status == 1 ? '启用' : '禁用'}</span>
                </div>
            </c:forEach>
        </div>
        
        <div class="mt-5">
            <a href="/exam_system/" class="btn btn-primary">返回首页</a>
        </div>
    </div>
</body>
</html>
