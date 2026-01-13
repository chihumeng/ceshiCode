<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${table.comment}列表</title>
    <!-- 引入Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- 引入Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <!-- 引入jQuery -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>
    <!-- 引入Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/js/bootstrap.min.js"></script>
    <style>
        .table-hover tbody tr:hover {
            background-color: #f5f5f5;
        }
        .pagination {
            margin: 0;
        }
        .search-form {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="page-header">
            <h1>${table.comment}管理 <small>列表</small></h1>
        </div>
        
        <!-- 操作按钮 -->
        <div class="row">
            <div class="col-xs-12">
                <a href="addorupdate.jsp" class="btn btn-primary">
                    <i class="fa fa-plus"></i> 新增
                </a>
            </div>
        </div>
        <br>
        
        <!-- 表格 -->
        <div class="panel panel-default">
            <div class="panel-body">
                <table class="table table-hover table-striped">
                    <thead>
                        <tr>
                            <th>序号</th>
                            ${hdbody}
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${list}" var="item" varStatus="status">
                            <tr>
                                <td>${status.index + 1}</td>
                                ${tdbody}
                                <td>
                                    <a href="addorupdate.jsp?id=${item.id}" class="btn btn-sm btn-info">
                                        <i class="fa fa-edit"></i> 编辑
                                    </a>
                                    <a href="#" onclick="deleteItem(${item.id})" class="btn btn-sm btn-danger">
                                        <i class="fa fa-trash"></i> 删除
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
        
        <!-- 分页 -->
        <div class="text-center">
            <ul class="pagination">
                <li><a href="#">上一页</a></li>
                <li class="active"><a href="#">1</a></li>
                <li><a href="#">2</a></li>
                <li><a href="#">3</a></li>
                <li><a href="#">下一页</a></li>
            </ul>
        </div>
    </div>
    
    <script type="text/javascript">
        function deleteItem(id) {
            if (confirm('确定要删除这条记录吗？')) {
                $.ajax({
                    url: '${table.entityPath}/delete/' + id,
                    type: 'POST',
                    success: function(result) {
                        if (result.success) {
                            alert('删除成功！');
                            window.location.reload();
                        } else {
                            alert('删除失败：' + result.message);
                        }
                    },
                    error: function() {
                        alert('操作失败，请稍后重试！');
                    }
                });
            }
        }
    </script>
</body>
</html>