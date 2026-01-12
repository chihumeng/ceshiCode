<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="菜单管理 - 考试系统" />
</jsp:include>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">菜单管理</h1>
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/admin/menu/add" class="btn btn-primary">添加菜单</a>
        </div>
        <div class="card">
            <div class="card-body">
                <h3 class="card-title mb-4">菜单树结构</h3>
                <div class="menu-tree">
                    <c:forEach items="${menus}" var="menu">
                        <div class="menu-item level-${menu.level} p-2 mb-1 border rounded">
                            <strong>${menu.name}</strong> (${menu.path})
                            <a href="${pageContext.request.contextPath}/admin/menu/edit/${menu.id}" class="btn btn-sm btn-primary ms-2">编辑</a>
                            <a href="${pageContext.request.contextPath}/admin/menu/delete/${menu.id}" class="btn btn-sm btn-danger ms-1" onclick="return confirm('确定要删除该菜单吗？');">删除</a>
                        </div>
                        <c:if test="${not empty menu.children}">
                            <c:forEach items="${menu.children}" var="childMenu">
                                <div class="menu-item level-${childMenu.level} p-2 mb-1 border rounded ms-5">
                                    └─ ${childMenu.name} (${childMenu.path})
                                    <a href="${pageContext.request.contextPath}/admin/menu/edit/${childMenu.id}" class="btn btn-sm btn-primary ms-2">编辑</a>
                                    <a href="${pageContext.request.contextPath}/admin/menu/delete/${childMenu.id}" class="btn btn-sm btn-danger ms-1" onclick="return confirm('确定要删除该菜单吗？');">删除</a>
                                </div>
                                <c:if test="${not empty childMenu.children}">
                                    <c:forEach items="${childMenu.children}" var="grandChildMenu">
                                        <div class="menu-item level-${grandChildMenu.level} p-2 mb-1 border rounded ms-10">
                                            └─ ${grandChildMenu.name} (${grandChildMenu.path})
                                            <a href="${pageContext.request.contextPath}/admin/menu/edit/${grandChildMenu.id}" class="btn btn-sm btn-primary ms-2">编辑</a>
                                            <a href="${pageContext.request.contextPath}/admin/menu/delete/${grandChildMenu.id}" class="btn btn-sm btn-danger ms-1" onclick="return confirm('确定要删除该菜单吗？');">删除</a>
                                        </div>
                                    </c:forEach>
                                </c:if>
                            </c:forEach>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>
</body>
</html>