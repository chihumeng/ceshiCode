<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="用户管理 - 考试系统" />
<%@ include file="/WEB-INF/views/common/header.jsp" %>
    <div class="container mt-5">
        <h1 class="mb-4">用户管理</h1>
        <div class="card">
            <div class="card-body">
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>用户名</th>
                            <th>邮箱</th>
                            <th>角色</th>
                            <th>状态</th>
                            <th>创建时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${users}" var="user">
                            <tr>
                                <td>${user.id}</td>
                                <td>${user.username}</td>
                                <td>${user.email}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${user.role == 'ROLE_ADMIN'}">管理员</c:when>
                                        <c:when test="${user.role == 'ROLE_TEACHER'}">教师</c:when>
                                        <c:otherwise>学生</c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${user.status == 1}">启用</c:when>
                                        <c:otherwise>禁用</c:otherwise>
                                    </c:choose>
                                </td>
                                <td>${user.createTime}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/admin/user/edit/${user.id}" class="btn btn-sm btn-primary">编辑</a>
                                    <a href="${pageContext.request.contextPath}/admin/user/delete/${user.id}" class="btn btn-sm btn-danger" onclick="return confirm('确定要删除该用户吗？');">删除</a>
                                    <a href="${pageContext.request.contextPath}/admin/user/resetPassword/${user.id}" class="btn btn-sm btn-warning" onclick="return confirm('确定要将密码重置为123456吗？');">重置密码</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>