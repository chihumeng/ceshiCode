<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>权限分配</title>
    <style>
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: inline-block;
            width: 100px;
            text-align: right;
            margin-right: 10px;
        }
        .btn {
            padding: 5px 10px;
            text-decoration: none;
            color: #fff;
            border-radius: 3px;
            display: inline-block;
            margin-right: 10px;
            border: none;
            cursor: pointer;
        }
        .btn-primary {
            background-color: #4CAF50;
        }
        .btn-cancel {
            background-color: #f44336;
        }
        .permission-tree {
            margin: 20px 0;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        .menu-item {
            margin: 5px 0;
            padding-left: 20px;
        }
        .menu-item.level-1 {
            padding-left: 0;
            font-weight: bold;
        }
        .menu-item.level-2 {
            padding-left: 20px;
        }
        .menu-item.level-3 {
            padding-left: 40px;
        }
    </style>
</head>
<body>
    <h1>权限分配 - ${role.name}</h1>
    <form action="/admin/permission/assign" method="post">
        <input type="hidden" name="roleId" value="${role.id}">
        <div class="form-group">
            <label for="roleName">角色名称：</label>
            <input type="text" id="roleName" value="${role.name}" readonly>
        </div>
        <div class="form-group">
            <label for="roleCode">角色代码：</label>
            <input type="text" id="roleCode" value="${role.code}" readonly>
        </div>
        <div class="permission-tree">
            <h3>菜单权限</h3>
            <c:forEach items="${allMenus}" var="menu">
                <c:if test="${menu.parentId == 0}">
                    <div class="menu-item level-${menu.level}">
                        <input type="checkbox" name="menuIds" value="${menu.id}" 
                               id="menu_${menu.id}" 
                               <c:forEach items="${roleMenus}" var="roleMenu">
                                   <c:if test="${menu.id == roleMenu.id}">checked</c:if>
                               </c:forEach>
                        >
                        <label for="menu_${menu.id}">${menu.name}</label>
                        
                        <!-- 显示子菜单 -->
                        <c:forEach items="${allMenus}" var="subMenu">
                            <c:if test="${subMenu.parentId == menu.id}">
                                <div class="menu-item level-${subMenu.level}">
                                    <input type="checkbox" name="menuIds" value="${subMenu.id}" 
                                           id="menu_${subMenu.id}" 
                                           <c:forEach items="${roleMenus}" var="roleMenu">
                                               <c:if test="${subMenu.id == roleMenu.id}">checked</c:if>
                                           </c:forEach>
                                    >
                                    <label for="menu_${subMenu.id}">${subMenu.name}</label>
                                    
                                    <!-- 显示三级菜单 -->
                                    <c:forEach items="${allMenus}" var="thirdMenu">
                                        <c:if test="${thirdMenu.parentId == subMenu.id}">
                                            <div class="menu-item level-${thirdMenu.level}">
                                                <input type="checkbox" name="menuIds" value="${thirdMenu.id}" 
                                                       id="menu_${thirdMenu.id}" 
                                                       <c:forEach items="${roleMenus}" var="roleMenu">
                                                           <c:if test="${thirdMenu.id == roleMenu.id}">checked</c:if>
                                                       </c:forEach>
                                                >
                                                <label for="menu_${thirdMenu.id}">${thirdMenu.name}</label>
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
        <div class="form-group">
            <label></label>
            <button type="submit" class="btn btn-primary">保存权限</button>
            <a href="/admin/permission/list" class="btn btn-cancel">取消</a>
        </div>
    </form>
</body>
</html>