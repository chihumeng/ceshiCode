<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="学生仪表板 - 考试系统" />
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
                        <a class="nav-link active" aria-current="page" href="${pageContext.request.contextPath}/student/dashboard">仪表板</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/student/examHistory">考试历史</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/student/profile">个人资料</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            ${user.username}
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
        <!-- 统计信息 -->
        <div class="mb-5">
            <h2 class="mb-3">统计信息</h2>
            <div class="row">
                <div class="col-md-4">
                    <div class="card bg-primary text-white">
                        <div class="card-body">
                            <h5 class="card-title">已参加考试</h5>
                            <p class="card-text display-4">${totalExams}</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card bg-success text-white">
                        <div class="card-body">
                            <h5 class="card-title">通过考试</h5>
                            <p class="card-text display-4">${passedExams}</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card bg-info text-white">
                        <div class="card-body">
                            <h5 class="card-title">平均分数</h5>
                            <p class="card-text display-4">${averageScore}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 可用试卷 -->
        <div class="mb-5">
            <h2 class="mb-3">可用试卷</h2>
            <div class="card">
                <div class="card-body">
                    <table class="table table-striped table-hover">
                        <thead>
                            <tr>
                                <th>试卷名称</th>
                                <th>描述</th>
                                <th>总分</th>
                                <th>考试时间</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${allPapers}" var="paper">
                                <tr>
                                    <td>${paper.name}</td>
                                    <td>${paper.description}</td>
                                    <td>${paper.totalScore}</td>
                                    <td>${paper.examTime}分钟</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/exam/start/${paper.id}" class="btn btn-sm btn-primary">开始考试</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        
        <!-- 最近考试记录 -->
        <div>
            <h2 class="mb-3">最近考试记录</h2>
            <div class="card">
                <div class="card-body">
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
                            <c:if test="${empty examRecords}">
                                <tr>
                                    <td colspan="5" class="text-center">暂无考试记录</td>
                                </tr>
                            </c:if>
                            <c:forEach items="${examRecords}" var="record" begin="0" end="4">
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
                    <c:if test="${not empty examRecords}">
                        <a href="${pageContext.request.contextPath}/student/examHistory" class="btn btn-sm btn-secondary">查看全部</a>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</body>
</html>