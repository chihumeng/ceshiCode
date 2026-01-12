<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="考试历史 - 考试系统" />
</jsp:include>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/student/dashboard">考试系统</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/student/dashboard">仪表板</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="${pageContext.request.contextPath}/student/examHistory">考试历史</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/student/profile">个人资料</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            ${pageContext.request.userPrincipal.name}
                        </a>
                        <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/student/profile">个人资料</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">退出登录</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-5">
        <h1 class="mb-4">考试历史</h1>
        
        <div class="card">
            <div class="card-body">
                <c:if test="${empty examRecords}">
                    <p class="text-center">暂无考试记录</p>
                </c:if>
                <c:if test="${not empty examRecords}">
                    <table class="table table-striped table-hover">
                        <thead>
                            <tr>
                                <th>试卷名称</th>
                                <th>考试时间</th>
                                <th>分数</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${examRecords}" var="record">
                                <tr>
                                    <td>${record.paperName}</td>
                                    <td>${record.createTime}</td>
                                    <td>${record.score}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${record.score >= 60}">
                                                <span class="badge bg-success">通过</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger">未通过</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/exam/result/${record.id}" class="btn btn-sm btn-info">查看详情</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
            </div>
        </div>
        
        <div class="mt-3">
            <a href="${pageContext.request.contextPath}/student/dashboard" class="btn btn-secondary">返回仪表板</a>
        </div>
    </div>
</body>
</html>