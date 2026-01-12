<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="编辑菜单 - 考试系统" />
</jsp:include>
<div class="container mt-5">
    <h1 class="mb-4">编辑菜单</h1>
    <div class="card">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/menu/edit" method="post">
                <input type="hidden" name="id" value="${menu.id}">
                <div class="mb-3 row">
                    <label for="name" class="col-sm-2 col-form-label">菜单名称：</label>
                    <div class="col-sm-10">
                        <input type="text" class="form-control" id="name" name="name" value="${menu.name}" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="path" class="col-sm-2 col-form-label">菜单路径：</label>
                    <div class="col-sm-10">
                        <input type="text" class="form-control" id="path" name="path" value="${menu.path}" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="parentId" class="col-sm-2 col-form-label">父菜单：</label>
                    <div class="col-sm-10">
                        <select class="form-select" id="parentId" name="parentId">
                            <option value="0" ${menu.parentId == 0 ? 'selected' : ''}>顶级菜单</option>
                            <c:forEach items="${allMenus}" var="m">
                                <option value="${m.id}" ${menu.parentId == m.id ? 'selected' : ''}>${m.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="level" class="col-sm-2 col-form-label">菜单级别：</label>
                    <div class="col-sm-10">
                        <input type="number" class="form-control" id="level" name="level" min="1" max="3" value="${menu.level}" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="sort" class="col-sm-2 col-form-label">排序：</label>
                    <div class="col-sm-10">
                        <input type="number" class="form-control" id="sort" name="sort" min="0" value="${menu.sort}" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="roles" class="col-sm-2 col-form-label">可访问角色：</label>
                    <div class="col-sm-10">
                        <input type="text" class="form-control" id="roles" name="roles" value="${menu.roles}" placeholder="如：ROLE_ADMIN,ROLE_TEACHER">
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="status" class="col-sm-2 col-form-label">状态：</label>
                    <div class="col-sm-10">
                        <select class="form-select" id="status" name="status">
                            <option value="1" ${menu.status == 1 ? 'selected' : ''}>启用</option>
                            <option value="0" ${menu.status == 0 ? 'selected' : ''}>禁用</option>
                        </select>
                    </div>
                </div>
                <div class="mb-3 row">
                    <div class="col-sm-10 offset-sm-2">
                        <button type="submit" class="btn btn-primary">保存</button>
                        <a href="${pageContext.request.contextPath}/admin/menu/list" class="btn btn-danger ms-2">取消</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>