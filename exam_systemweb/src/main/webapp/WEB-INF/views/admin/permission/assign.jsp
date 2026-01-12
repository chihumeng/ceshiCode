<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp">
    <jsp:param name="pageTitle" value="权限分配 - 考试系统" />
</jsp:include>
<div class="container mt-5">
    <h1 class="mb-4">权限分配 - ${role.name}</h1>
    <div class="card">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/permission/assign" method="post">
                <input type="hidden" name="roleId" value="${role.id}">
                <div class="mb-3 row">
                    <label for="roleName" class="col-sm-2 col-form-label">角色名称：</label>
                    <div class="col-sm-10">
                        <input type="text" class="form-control" id="roleName" value="${role.name}" readonly>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="roleCode" class="col-sm-2 col-form-label">角色代码：</label>
                    <div class="col-sm-10">
                        <input type="text" class="form-control" id="roleCode" value="${role.code}" readonly>
                    </div>
                </div>
                <div class="card mt-4">
                    <div class="card-header">
                        <h3>菜单权限</h3>
                    </div>
                    <div class="card-body">
                        <div style="max-height: 500px; overflow-y: auto;">
                            <c:forEach items="${allMenus}" var="menu">
                                <c:if test="${menu.parentId == 0}">
                                    <div class="mb-3">
                                        <div class="form-check">
                                            <input type="checkbox" class="form-check-input" name="menuIds" value="${menu.id}" 
                                                   id="menu_${menu.id}" 
                                                   <c:forEach items="${roleMenus}" var="roleMenu">
                                                       <c:if test="${menu.id == roleMenu.id}">checked</c:if>
                                                   </c:forEach>
                                            >
                                            <label class="form-check-label fw-bold" for="menu_${menu.id}">${menu.name}</label>
                                        </div>
                                        
                                        <!-- 显示子菜单 -->
                                        <c:forEach items="${allMenus}" var="subMenu">
                                            <c:if test="${subMenu.parentId == menu.id}">
                                                <div class="ml-4 mt-2">
                                                    <div class="form-check">
                                                        <input type="checkbox" class="form-check-input" name="menuIds" value="${subMenu.id}" 
                                                               id="menu_${subMenu.id}" 
                                                               <c:forEach items="${roleMenus}" var="roleMenu">
                                                                   <c:if test="${subMenu.id == roleMenu.id}">checked</c:if>
                                                               </c:forEach>
                                                        >
                                                        <label class="form-check-label" for="menu_${subMenu.id}">${subMenu.name}</label>
                                                    </div>
                                                    
                                                    <!-- 显示三级菜单 -->
                                                    <c:forEach items="${allMenus}" var="thirdMenu">
                                                        <c:if test="${thirdMenu.parentId == subMenu.id}">
                                                            <div class="ml-4 mt-1">
                                                                <div class="form-check">
                                                                    <input type="checkbox" class="form-check-input" name="menuIds" value="${thirdMenu.id}" 
                                                                           id="menu_${thirdMenu.id}" 
                                                                           <c:forEach items="${roleMenus}" var="roleMenu">
                                                                               <c:if test="${thirdMenu.id == roleMenu.id}">checked</c:if>
                                                                           </c:forEach>
                                                                    >
                                                                    <label class="form-check-label" for="menu_${thirdMenu.id}">${thirdMenu.name}</label>
                                                                </div>
                                                            </div>
                                                        </c:if>
                                                    </c:forEach>
                                                </div>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                </div>
                <div class="mt-4 row">
                    <div class="col-sm-10 offset-sm-2">
                        <button type="submit" class="btn btn-primary">保存权限</button>
                        <a href="${pageContext.request.contextPath}/admin/permission/list" class="btn btn-danger ms-2">取消</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>