<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>系统健康检查 - 简化版</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            margin: 100px;
        }
        .status-container {
            padding: 30px;
            border-radius: 10px;
            display: inline-block;
        }
        .status-up {
            background-color: #d4edda;
            color: #155724;
            border: 2px solid #c3e6cb;
        }
        .status-down {
            background-color: #f8d7da;
            color: #721c24;
            border: 2px solid #f5c6cb;
        }
        h1 {
            margin-bottom: 20px;
        }
        p {
            font-size: 1.1em;
        }
    </style>
</head>
<body>
    <div class="status-container <c:if test="${status == 'UP'}">status-up</c:if><c:if test="${status == 'DOWN'}">status-down</c:if>">
        <h1>系统状态: ${status}</h1>
        <p>${message}</p>
    </div>
</body>
</html>
