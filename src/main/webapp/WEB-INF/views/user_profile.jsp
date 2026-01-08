<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户信息</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>用户信息</h2>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <form method="post" action="/user/profile/update">
            <div class="mb-3">
                <label for="id" class="form-label">用户ID</label>
                <input type="text" class="form-control" id="id" name="id" value="${user.id}" readonly>
            </div>
            <div class="mb-3">
                <label for="username" class="form-label">用户名</label>
                <input type="text" class="form-control" id="username" name="username" value="${user.username}" readonly>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">邮箱</label>
                <input type="email" class="form-control" id="email" name="email" value="${user.email}">
            </div>
            <div class="mb-3">
                <label for="phone" class="form-label">电话</label>
                <input type="text" class="form-control" id="phone" name="phone" value="${user.phone}">
            </div>
            <div class="mb-3">
                <label for="realName" class="form-label">真实姓名</label>
                <input type="text" class="form-control" id="realName" name="realName" value="${user.realName}">
            </div>
            <button type="submit" class="btn btn-primary">保存修改</button>
            <a href="/" class="btn btn-secondary">返回首页</a>
        </form>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>