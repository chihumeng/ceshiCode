</main>
</div>

<!-- 页脚 -->
<footer class="footer bg-dark text-white text-center py-3">
    <div class="container">
        <p class="mb-0" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8">&copy; 2026 考试系统管理端. All rights reserved.</p>
    </div>
</footer>
</div>

<!-- 退出登录表单 -->
<form id="logoutForm" action="${pageContext.request.contextPath}/logout" method="post" style="display: none;">
    <input type="hidden" name="_csrf" value="${_csrf.token}">
</form>

<!-- 引入jQuery -->
<script src="${pageContext.request.contextPath}/static/js/jquery.min.js"></script>

<!-- 引入本地Bootstrap JS -->
<script src="${pageContext.request.contextPath}/static/js/bootstrap.bundle.min.js"></script>

<script>
    // 菜单折叠功能
    document.addEventListener('DOMContentLoaded', function() {
        const navGroupTitles = document.querySelectorAll('.nav-group-title');
        
        navGroupTitles.forEach(title => {
            title.addEventListener('click', function() {
                const navGroup = this.parentElement;
                navGroup.classList.toggle('collapsed');
                navGroup.classList.toggle('active');
            });
        });
    });

    // 为当前页面添加active类
    document.addEventListener('DOMContentLoaded', function () {
        var currentPath = window.location.pathname;
        var links = document.querySelectorAll('.sidebar-nav a');
        links.forEach(function (link) {
            var linkPath = link.getAttribute('href');
            if (currentPath.endsWith(linkPath)) {
                link.classList.add('active');
                // 展开当前菜单组
                var navGroup = link.closest('.nav-group');
                if (navGroup) {
                    navGroup.classList.add('active-group');
                }
            }
        });
    });
</script>
</body>
</html>