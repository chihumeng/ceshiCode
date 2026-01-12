<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>编辑菜单</title>
    <style>
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: inline-block;
            width: 100px;
            text-align: right;
            margin-right: 10px;
        }
        input[type="text"], select, input[type="number"] {
            width: 300px;
            padding: 5px;
        }
        .btn {
            padding: 5px 10px;
            text-decoration: none;
            color: #fff;
            border-radius: 3px;
            display: inline-block;
            margin-right: 10px;
            border: none;
            cursor: pointer;
        }
        .btn-primary {
            background-color: #4CAF50;
        }
        .btn-cancel {
            background-color: #f44336;
        }
    </style>
</head>
<body>
    <h1>编辑菜单</h1>
    <form action="/admin/menu/edit" method="post">
        <input type="hidden" name="id" value="${menu.id}">
        <div class="form-group">
            <label for="name">菜单名称：</label>
            <input type="text" id="name" name="name" value="${menu.name}" required>
        </div>
        <div class="form-group">
            <label for="path">菜单路径：</label>
            <input type="text" id="path" name="path" value="${menu.path}" required>
        </div>
        <div class="form-group">
            <label for="parentId">父菜单：</label>
            <select id="parentId" name="parentId">
                <option value="0" ${menu.parentId == 0 ? 'selected' : ''}>顶级菜单</option>
                <c:forEach items="${allMenus}" var="m">
                    <option value="${m.id}" ${menu.parentId == m.id ? 'selected' : ''}>${m.name}</option>
                </c:forEach>
            </select>
        </div>
        <div class="form-group">
            <label for="level">菜单级别：</label>
            <input type="number" id="level" name="level" min="1" max="3" value="${menu.level}" required>
        </div>
        <div class="form-group">
            <label for="sort">排序：</label>
            <input type="number" id="sort" name="sort" min="0" value="${menu.sort}" required>
        </div>
        <div class="form-group">
            <label for="roles">可访问角色：</label>
            <input type="text" id="roles" name="roles" value="${menu.roles}" placeholder="如：ROLE_ADMIN,ROLE_TEACHER">
        </div>
        <div class="form-group">
            <label for="status">状态：</label>
            <select id="status" name="status">
                <option value="1" ${menu.status == 1 ? 'selected' : ''}>启用</option>
                <option value="0" ${menu.status == 0 ? 'selected' : ''}>禁用</option>
            </select>
        </div>
        <div class="form-group">
            <label></label>
            <button type="submit" class="btn btn-primary">保存</button>
            <a href="/admin/menu/list" class="btn btn-cancel">取消</a>
        </div>
    </form>
</body>
</html>