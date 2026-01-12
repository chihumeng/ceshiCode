<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>系统健康检查</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .health-container {
            max-width: 800px;
            margin: 50px auto;
        }
        .status-card {
            margin-bottom: 20px;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .status-normal {
            border-left: 5px solid #28a745;
            background-color: #f8fff8;
        }
        .status-abnormal {
            border-left: 5px solid #dc3545;
            background-color: #fff8f8;
        }
        .overall-status {
            font-size: 1.2em;
            font-weight: bold;
            margin-bottom: 30px;
            padding: 15px;
            border-radius: 8px;
        }
        .overall-normal {
            background-color: #d4edda;
            color: #155724;
        }
        .overall-abnormal {
            background-color: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
    <div class="container health-container">
        <h1 class="text-center mb-4">系统健康检查</h1>
        
        <!-- 整体状态 -->
        <div class="overall-status <c:if test="${overallStatus == '正常'}">overall-normal</c:if><c:if test="${overallStatus != '正常'}">overall-abnormal</c:if>">
            系统整体状态: ${overallStatus}
        </div>
        
        <!-- 检查结果列表 -->
        <div class="checks-list">
            <c:forEach items="${checks}" var="check">
                <div class="status-card <c:if test="${check.status == '正常'}">status-normal</c:if><c:if test="${check.status != '正常'}">status-abnormal</c:if>">
                    <h4>${check.name}</h4>
                    <p>状态: <strong>${check.status}</strong></p>
                    <p>消息: ${check.message}</p>
                </div>
            </c:forEach>
        </div>
        
        <!-- 返回首页链接 -->
        <div class="text-center mt-5">
            <a href="/exam_system/" class="btn btn-primary">返回首页</a>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
