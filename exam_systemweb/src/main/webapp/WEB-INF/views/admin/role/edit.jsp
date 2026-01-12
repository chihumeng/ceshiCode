<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>编辑角色</title>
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
        input[type="text"], textarea {
            width: 300px;
            padding: 5px;
        }
        textarea {
            height: 100px;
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
    <h1>编辑角色</h1>
    <form action="/admin/role/edit" method="post">
        <input type="hidden" name="id" value="${role.id}">
        <div class="form-group">
            <label for="name">角色名称：</label>
            <input type="text" id="name" name="name" value="${role.name}" required>
        </div>
        <div class="form-group">
            <label for="code">角色代码：</label>
            <input type="text" id="code" name="code" value="${role.code}" required>
        </div>
        <div class="form-group">
            <label for="description">角色描述：</label>
            <textarea id="description" name="description">${role.description}</textarea>
        </div>
        <div class="form-group">
            <label for="status">状态：</label>
            <select id="status" name="status">
                <option value="1" ${role.status == 1 ? 'selected' : ''}>启用</option>
                <option value="0" ${role.status == 0 ? 'selected' : ''}>禁用</option>
            </select>
        </div>
        <div class="form-group">
            <label></label>
            <button type="submit" class="btn btn-primary">保存</button>
            <a href="/admin/role/list" class="btn btn-cancel">取消</a>
        </div>
    </form>
</body>
</html>