<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>菜单管理</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f2f2f2;
        }
        .btn {
            padding: 5px 10px;
            text-decoration: none;
            color: #fff;
            border-radius: 3px;
            display: inline-block;
            margin-right: 5px;
        }
        .btn-primary {
            background-color: #4CAF50;
        }
        .btn-edit {
            background-color: #008CBA;
        }
        .btn-delete {
            background-color: #f44336;
        }
        .actions {
            margin-bottom: 20px;
        }
        .menu-tree {
            margin: 20px 0;
        }
        .menu-item {
            margin: 5px 0;
            padding-left: 20px;
        }
        .menu-item.level-1 {
            padding-left: 0;
            font-weight: bold;
        }
        .menu-item.level-2 {
            padding-left: 20px;
        }
        .menu-item.level-3 {
            padding-left: 40px;
        }
    </style>
</head>
<body>
    <h1>菜单管理</h1>
    <div class="actions">
        <a href="/admin/menu/add" class="btn btn-primary">添加菜单</a>
    </div>
    <div class="menu-tree">
        <h3>菜单树结构</h3>
        <c:forEach items="${menus}" var="menu">
            <div class="menu-item level-${menu.level}">
                ${menu.name} (${menu.path})
                <a href="/admin/menu/edit/${menu.id}" class="btn btn-edit">编辑</a>
                <a href="/admin/menu/delete/${menu.id}" class="btn btn-delete" onclick="return confirm('确定要删除该菜单吗？');">删除</a>
            </div>
            <c:if test="${not empty menu.children}">
                <c:forEach items="${menu.children}" var="childMenu">
                    <div class="menu-item level-${childMenu.level}">
                        └─ ${childMenu.name} (${childMenu.path})
                        <a href="/admin/menu/edit/${childMenu.id}" class="btn btn-edit">编辑</a>
                        <a href="/admin/menu/delete/${childMenu.id}" class="btn btn-delete" onclick="return confirm('确定要删除该菜单吗？');">删除</a>
                    </div>
                    <c:if test="${not empty childMenu.children}">
                        <c:forEach items="${childMenu.children}" var="grandChildMenu">
                            <div class="menu-item level-${grandChildMenu.level}">
                                └─ ${grandChildMenu.name} (${grandChildMenu.path})
                                <a href="/admin/menu/edit/${grandChildMenu.id}" class="btn btn-edit">编辑</a>
                                <a href="/admin/menu/delete/${grandChildMenu.id}" class="btn btn-delete" onclick="return confirm('确定要删除该菜单吗？');">删除</a>
                            </div>
                        </c:forEach>
                    </c:if>
                </c:forEach>
            </c:if>
        </c:forEach>
    </div>
</body>
</html>