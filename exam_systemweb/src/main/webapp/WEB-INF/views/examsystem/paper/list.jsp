<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="试卷管理" />
<%@ include file="/WEB-INF/views/common/header.jsp" %>
    <div class="container-fluid p-4">
        <div class="card shadow-sm">
            <div class="card-header d-flex justify-content-between align-items-center bg-primary text-white">
                <h5 class="card-title mb-0">
                    <i class="fa fa-question-circle me-2"></i>试卷管理
                </h5>
                <a href="${pageContext.request.contextPath}/admin/question/add" class="btn btn-light btn-sm">
                    <i class="fa fa-plus me-1"></i>添加题目
                </a>
            </div>
            <div class="card-body">
                <!-- 筛选条件 -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h6 class="card-title mb-0">筛选条件</h6>
                    </div>
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/question/list" method="get" class="row g-3">
                            <div class="col-md-4">
                                <label for="categoryId" class="form-label">分类</label>
                                <select class="form-select" id="categoryId" name="categoryId">
                                    <option value="">全部分类</option>
                                    <c:forEach var="category" items="${categories}">
                                        <option value="${category.id}" ${categoryId == category.id ? 'selected' : ''}>${category.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="difficulty" class="form-label">难度</label>
                                <select class="form-select" id="difficulty" name="difficulty">
                                    <option value="">全部难度</option>
                                    <option value="1" ${difficulty == 1 ? 'selected' : ''}>简单</option>
                                    <option value="2" ${difficulty == 2 ? 'selected' : ''}>中等</option>
                                    <option value="3" ${difficulty == 3 ? 'selected' : ''}>困难</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="type" class="form-label">类型</label>
                                <select class="form-select" id="type" name="type">
                                    <option value="">全部类型</option>
                                    <option value="1" ${type == 1 ? 'selected' : ''}>单选题</option>
                                    <option value="2" ${type == 2 ? 'selected' : ''}>多选题</option>
                                    <option value="3" ${type == 3 ? 'selected' : ''}>判断题</option>
                                    <option value="4" ${type == 4 ? 'selected' : ''}>填空题</option>
                                    <option value="5" ${type == 5 ? 'selected' : ''}>简答题</option>
                                </select>
                            </div>
                            <div class="col-md-12">
                                <button type="submit" class="btn btn-primary me-2">
                                    <i class="fa fa-search me-1"></i>筛选
                                </button>
                                <a href="${pageContext.request.contextPath}/question/list" class="btn btn-secondary">
                                    <i class="fa fa-refresh me-1"></i>重置
                                </a>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- 题目列表 -->
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>试卷名称</th>
                            <th>试卷描述</th>
                            <th>总分</th>
                            <th>考试时长（分钟）</th>
                            <th>创建者ID</th>
                            <th>状态：1-启用，0-禁用</th>
                            <th>创建时间</th>
                            <th>更新时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="paperList" items="${paperList}">
                            <tr>
                                <td>${paperList.id}</td>
                                <td>${paperList.name}</td>
                                <td>${paperList.description}</td>
                                <td>${paperList.totalScore}</td>
                                <td>${paperList.duration}</td>
                                <td>${paperList.creatorId}</td>
                                <td>${paperList.status}</td>
                                <td>${paperList.createTime}</td>
                                <td>${paperList.updateTime}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                
                <!-- 分页控件 -->
                <nav aria-label="Page navigation" class="mt-4">
                    <ul class="pagination justify-content-center">
                        <li class="page-item ${page == 1 ? 'disabled' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/question/list?page=1&pageSize=${pageSize}&categoryId=${categoryId}&difficulty=${difficulty}&type=${type}" aria-label="First">
                                <span aria-hidden="true">&laquo;&laquo;</span>
                            </a>
                        </li>
                        <li class="page-item ${page == 1 ? 'disabled' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/question/list?page=${page - 1}&pageSize=${pageSize}&categoryId=${categoryId}&difficulty=${difficulty}&type=${type}" aria-label="Previous">
                                <span aria-hidden="true">&laquo;</span>
                            </a>
                        </li>
                        
                        <!-- 页码 -->
                        <c:forEach begin="1" end="${pages}" var="i">
                            <li class="page-item ${i == page ? 'active' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/question/list?page=${i}&pageSize=${pageSize}&categoryId=${categoryId}&difficulty=${difficulty}&type=${type}">${i}</a>
                            </li>
                        </c:forEach>
                        
                        <li class="page-item ${page == pages ? 'disabled' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/question/list?page=${page + 1}&pageSize=${pageSize}&categoryId=${categoryId}&difficulty=${difficulty}&type=${type}" aria-label="Next">
                                <span aria-hidden="true">&raquo;</span>
                            </a>
                        </li>
                        <li class="page-item ${page == pages ? 'disabled' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/question/list?page=${pages}&pageSize=${pageSize}&categoryId=${categoryId}&difficulty=${difficulty}&type=${type}" aria-label="Last">
                                <span aria-hidden="true">&raquo;&raquo;</span>
                            </a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>

</body>
</html>