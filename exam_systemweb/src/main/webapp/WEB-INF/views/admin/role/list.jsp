<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>角色管理</title>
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
    </style>
</head>
<body>
    <h1>角色管理</h1>
    <div class="actions">
        <a href="/admin/role/add" class="btn btn-primary">添加角色</a>
    </div>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>角色名称</th>
                <th>角色代码</th>
                <th>描述</th>
                <th>状态</th>
                <th>创建时间</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${roles}" var="role">
                <tr>
                    <td>${role.id}</td>
                    <td>${role.name}</td>
                    <td>${role.code}</td>
                    <td>${role.description}</td>
                    <td>${role.status == 1 ? '启用' : '禁用'}</td>
                    <td>${role.createTime}</td>
                    <td>
                        <a href="/admin/role/edit/${role.id}" class="btn btn-edit">编辑</a>
                        <a href="/admin/role/delete/${role.id}" class="btn btn-delete" onclick="return confirm('确定要删除该角色吗？');">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>