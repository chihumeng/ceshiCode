<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="角色管理 - 考试系统" />
</jsp:include>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">角色管理</h1>
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/admin/role/add" class="btn btn-primary">添加角色</a>
        </div>
        <div class="card">
            <div class="card-body">
                <table class="table table-striped table-hover">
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
                                    <a href="${pageContext.request.contextPath}/admin/role/edit/${role.id}" class="btn btn-sm btn-primary">编辑</a>
                                    <a href="${pageContext.request.contextPath}/admin/role/delete/${role.id}" class="btn btn-sm btn-danger" onclick="return confirm('确定要删除该角色吗？');">删除</a>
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