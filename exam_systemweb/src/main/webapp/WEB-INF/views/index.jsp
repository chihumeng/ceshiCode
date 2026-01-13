<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setAttribute("pageTitle", "后台管理首页"); %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>
<div class="container-fluid p-4">
    <!-- 欢迎卡片 -->
    <div class="card mb-4 shadow-sm">
        <div class="card-body">
            <h1 class="card-title">欢迎使用考试系统后台管理</h1>
            <p class="card-text">这是一个功能完善的计算机等级考试在线题库系统</p>
        </div>
    </div>
    
    <!-- 统计卡片 -->
    <div class="row g-4">
        <div class="col-md-3">
            <div class="stat-card h-100">
                <div class="card-body">
                    <h3 class="card-title text-center mb-3">考试数量</h3>
                    <p class="text-center display-4"><strong>${examCount}</strong></p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card h-100">
                <div class="card-body">
                    <h3 class="card-title text-center mb-3">题目数量</h3>
                    <p class="text-center display-4"><strong>${questionCount}</strong></p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card h-100">
                <div class="card-body">
                    <h3 class="card-title text-center mb-3">用户数量</h3>
                    <p class="text-center display-4"><strong>${userCount}</strong></p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card h-100">
                <div class="card-body">
                    <h3 class="card-title text-center mb-3">考试记录</h3>
                    <p class="text-center display-4"><strong>${recordCount}</strong></p>
                </div>
            </div>
        </div>
    </div>
</div>
    
<%--    <script>--%>
<%--        // 统计数字动画效果 - 优化版本--%>
<%--        document.addEventListener('DOMContentLoaded', function() {--%>
<%--            // 只在桌面设备和可见区域内执行动画--%>
<%--            if (window.innerWidth > 768) {--%>
<%--                const stats = document.querySelectorAll('.stat-card strong');--%>
<%--                --%>
<%--                // 创建Intersection Observer来检测元素是否可见--%>
<%--                const observer = new IntersectionObserver((entries) => {--%>
<%--                    entries.forEach(entry => {--%>
<%--                        if (entry.isIntersecting) {--%>
<%--                            const element = entry.target;--%>
<%--                            const targetText = element.textContent.trim();--%>
<%--                            const target = parseInt(targetText);--%>
<%--                            --%>
<%--                            // 如果不是数字，直接跳过--%>
<%--                            if (isNaN(target)) {--%>
<%--                                return;--%>
<%--                            }--%>
<%--                            --%>
<%--                            let count = 0;--%>
<%--                            const duration = 1200; // 动画持续时间--%>
<%--                            const startTime = performance.now();--%>
<%--                            --%>
<%--                            function animate(currentTime) {--%>
<%--                                const elapsed = currentTime - startTime;--%>
<%--                                const progress = Math.min(elapsed / duration, 1);--%>
<%--                                --%>
<%--                                // 使用缓动函数使动画更自然--%>
<%--                                const easeOutQuad = progress * (2 - progress);--%>
<%--                                count = target * easeOutQuad;--%>
<%--                                --%>
<%--                                element.textContent = Math.round(count);--%>
<%--                                --%>
<%--                                if (progress < 1) {--%>
<%--                                    requestAnimationFrame(animate);--%>
<%--                                }--%>
<%--                            }--%>
<%--                            --%>
<%--                            // 开始动画--%>
<%--                            requestAnimationFrame(animate);--%>
<%--                            --%>
<%--                            // 停止观察该元素--%>
<%--                            observer.unobserve(element);--%>
<%--                        }--%>
<%--                    });--%>
<%--                }, {--%>
<%--                    threshold: 0.5 // 当元素50%可见时触发--%>
<%--                });--%>
<%--                --%>
<%--                // 观察所有统计数字元素--%>
<%--                stats.forEach(stat => observer.observe(stat));--%>
<%--            }--%>
<%--        });--%>
<%--    </script>--%>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>