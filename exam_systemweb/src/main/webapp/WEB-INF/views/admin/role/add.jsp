<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>添加角色</title>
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
    <h1>添加角色</h1>
    <form action="/admin/role/add" method="post">
        <div class="form-group">
            <label for="name">角色名称：</label>
            <input type="text" id="name" name="name" required>
        </div>
        <div class="form-group">
            <label for="code">角色代码：</label>
            <input type="text" id="code" name="code" required>
        </div>
        <div class="form-group">
            <label for="description">角色描述：</label>
            <textarea id="description" name="description"></textarea>
        </div>
        <div class="form-group">
            <label for="status">状态：</label>
            <select id="status" name="status">
                <option value="1">启用</option>
                <option value="0">禁用</option>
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