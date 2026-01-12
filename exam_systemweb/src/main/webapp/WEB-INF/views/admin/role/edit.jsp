<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="编辑角色 - 考试系统" />
</jsp:include>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">编辑角色</h1>
        <div class="card">
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/admin/role/edit" method="post">
                    <input type="hidden" name="id" value="${role.id}">
                    <div class="mb-3 row">
                        <label for="name" class="col-sm-2 col-form-label">角色名称：</label>
                        <div class="col-sm-10">
                            <input type="text" class="form-control" id="name" name="name" value="${role.name}" required>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="code" class="col-sm-2 col-form-label">角色代码：</label>
                        <div class="col-sm-10">
                            <input type="text" class="form-control" id="code" name="code" value="${role.code}" required>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="description" class="col-sm-2 col-form-label">角色描述：</label>
                        <div class="col-sm-10">
                            <textarea class="form-control" id="description" name="description" rows="3">${role.description}</textarea>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="status" class="col-sm-2 col-form-label">状态：</label>
                        <div class="col-sm-10">
                            <select class="form-control" id="status" name="status">
                                <option value="1" ${role.status == 1 ? 'selected' : ''}>启用</option>
                                <option value="0" ${role.status == 0 ? 'selected' : ''}>禁用</option>
                            </select>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <div class="col-sm-10 offset-sm-2">
                            <button type="submit" class="btn btn-primary">保存</button>
                            <a href="${pageContext.request.contextPath}/admin/role/list" class="btn btn-secondary ms-2">取消</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>