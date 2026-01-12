<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="添加角色 - 考试系统" />
</jsp:include>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">添加角色</h1>
        <div class="card">
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/admin/role/add" method="post">
                    <div class="mb-3 row">
                        <label for="name" class="col-sm-2 col-form-label">角色名称：</label>
                        <div class="col-sm-10">
                            <input type="text" class="form-control" id="name" name="name" required>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="code" class="col-sm-2 col-form-label">角色代码：</label>
                        <div class="col-sm-10">
                            <input type="text" class="form-control" id="code" name="code" required>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="description" class="col-sm-2 col-form-label">角色描述：</label>
                        <div class="col-sm-10">
                            <textarea class="form-control" id="description" name="description" rows="3"></textarea>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="status" class="col-sm-2 col-form-label">状态：</label>
                        <div class="col-sm-10">
                            <select class="form-control" id="status" name="status">
                                <option value="1">启用</option>
                                <option value="0">禁用</option>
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