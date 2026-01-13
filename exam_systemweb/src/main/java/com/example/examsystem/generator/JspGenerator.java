package com.example.examsystem.generator;

import cn.hutool.core.io.file.FileWriter;

import java.io.File;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * JSP页面生成工具
 */
public class JspGenerator {
    
    // 数据库配置
    private static final String DB_URL = "jdbc:mysql://localhost:3306/exam_system?useSSL=false&useUnicode=true&characterEncoding=utf-8&serverTimezone=GMT%2B8";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "200314";
    
    public static void main(String[] args) {
        try {
            System.out.println("开始生成JSP页面...");
            
            // 生成用户模块JSP页面
            generateJspPages("user", "user");
            
            // 生成题目模块JSP页面
            generateJspPages("question", "question");
            
            // 生成分类模块JSP页面
            generateJspPages("category", "category");
            
            System.out.println("JSP页面生成完成！");
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("生成JSP页面失败: " + e.getMessage());
        }
    }
    
    /**
     * 生成指定模块的JSP页面
     */
    public static void generateJspPages(String moduleName, String tableName) throws Exception {
        System.out.println("\n生成模块: " + moduleName + ", 表: " + tableName);
        
        // 获取项目根路径
        String projectPath = System.getProperty("user.dir");
        
        // 生成JSP页面路径
        String jspPath = projectPath + "\\src\\main\\webapp\\WEB-INF\\views\\" + moduleName + "\\" + tableName + "\\";
        
        // 创建目录
        new File(jspPath).mkdirs();
        
        // 获取表信息
        CustomTableInfo tableInfo = getTableInfo(tableName);
        
        // 生成列表页
        generateListJsp(tableInfo, jspPath);
        
        // 生成新增/编辑页
        generateAddOrUpdateJsp(tableInfo, jspPath);
    }
    
    /**
     * 从数据库获取表信息
     */
    private static CustomTableInfo getTableInfo(String tableName) throws SQLException {
        CustomTableInfo tableInfo = new CustomTableInfo();
        tableInfo.setName(tableName);
        tableInfo.setComment(getTableComment(tableName));
        tableInfo.setEntityPath(capitalizeFirstLetter(tableName));
        
        // 获取表字段信息
        List<CustomTableField> fields = getTableFields(tableName);
        tableInfo.setFields(fields);
        
        return tableInfo;
    }
    
    /**
     * 获取表注释
     */
    private static String getTableComment(String tableName) throws SQLException {
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
             Statement stmt = conn.createStatement()) {
            
            ResultSet rs = stmt.executeQuery("SHOW TABLE STATUS LIKE '" + tableName + "'");
            if (rs.next()) {
                return rs.getString("Comment");
            }
        }
        return tableName;
    }
    
    /**
     * 获取表字段信息
     */
    private static List<CustomTableField> getTableFields(String tableName) throws SQLException {
        List<CustomTableField> fields = new ArrayList<>();
        
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
             Statement stmt = conn.createStatement()) {
            
            ResultSet rs = stmt.executeQuery("SHOW FULL COLUMNS FROM `" + tableName + "`");
            
            while (rs.next()) {
                CustomTableField field = new CustomTableField();
                field.setName(rs.getString("Field"));
                field.setComment(rs.getString("Comment"));
                field.setType(rs.getString("Type"));
                field.setNullable("YES".equals(rs.getString("Null")));
                
                fields.add(field);
            }
        }
        
        return fields;
    }
    
    /**
     * 生成列表页JSP
     */
    private static void generateListJsp(CustomTableInfo tableInfo, String jspPath) throws Exception {
        String listContent = getListJspContent(tableInfo);
        writeFile(jspPath + "list.jsp", listContent);
        System.out.println("生成列表页: " + jspPath + "list.jsp");
    }
    
    /**
     * 生成新增/编辑页JSP
     */
    private static void generateAddOrUpdateJsp(CustomTableInfo tableInfo, String jspPath) throws Exception {
        String addOrUpdateContent = getAddOrUpdateJspContent(tableInfo);
        writeFile(jspPath + "addorupdate.jsp", addOrUpdateContent);
        System.out.println("生成新增/编辑页: " + jspPath + "addorupdate.jsp");
    }
    
    /**
     * 获取列表页JSP内容
     */
    private static String getListJspContent(CustomTableInfo tableInfo) {
        StringBuilder content = new StringBuilder();
        
        content.append("<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>")
               .append("\n<%@ taglib prefix=\"c\" uri=\"http://java.sun.com/jsp/jstl/core\" %>")
               .append("\n<!DOCTYPE html>")
               .append("\n<html lang=\"zh-CN\">")
               .append("\n<head>")
               .append("\n    <meta charset=\"UTF-8\">")
               .append("\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">")
               .append("\n    <title>").append(tableInfo.getComment() != null ? tableInfo.getComment() : tableInfo.getName()).append("列表</title>")
               .append("\n    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/css/bootstrap.min.css\" rel=\"stylesheet\">")
               .append("\n    <script src=\"https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js\"></script>")
               .append("\n    <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/js/bootstrap.min.js\"></script>")
               .append("\n</head>")
               .append("\n<body>")
               .append("\n    <div class=\"container\">")
               .append("\n        <h1>").append(tableInfo.getComment() != null ? tableInfo.getComment() : tableInfo.getName()).append("管理</h1>")
               .append("\n        <a href=\"addorupdate.jsp\" class=\"btn btn-primary\">新增</a>")
               .append("\n        <table class=\"table table-hover\">")
               .append("\n            <thead>")
               .append("\n                <tr>")
               .append("\n                    <th>ID</th>");
        
        // 生成表头
        for (CustomTableField field : tableInfo.getFields()) {
            if (field.getName().equals("id") || field.getName().equals("status") || field.getName().equals("create_id")
                || field.getName().equals("create_time") || field.getName().equals("update_time") || field.getName().equals("update_id")) {
                continue;
            }
            
            content.append("\n                    <th>").append(field.getComment() != null ? field.getComment() : field.getName()).append("</th>");
        }
        
        content.append("\n                    <th>操作</th>")
               .append("\n                </tr>")
               .append("\n            </thead>")
               .append("\n            <tbody>")
               .append("\n                <c:forEach items=\"${list}\" var=\"item\" varStatus=\"status\">")
               .append("\n                    <tr>")
               .append("\n                        <td>${item.id}</td>");
        
        // 生成表格内容
        for (CustomTableField field : tableInfo.getFields()) {
            if (field.getName().equals("id") || field.getName().equals("status") || field.getName().equals("create_id")
                || field.getName().equals("create_time") || field.getName().equals("update_time") || field.getName().equals("update_id")) {
                continue;
            }
            
            String fieldName = getHumpStr(field.getName());
            content.append("\n                        <td>${item.").append(fieldName).append("}</td>");
        }
        
        content.append("\n                        <td>")
               .append("\n                            <a href=\"addorupdate.jsp?id=${item.id}\" class=\"btn btn-sm btn-info\">编辑</a>")
               .append("\n                            <a href=\"delete/${item.id}\" class=\"btn btn-sm btn-danger\">删除</a>")
               .append("\n                        </td>")
               .append("\n                    </tr>")
               .append("\n                </c:forEach>")
               .append("\n            </tbody>")
               .append("\n        </table>")
               .append("\n    </div>")
               .append("\n</body>")
               .append("\n</html>");
        
        return content.toString();
    }
    
    /**
     * 获取新增/编辑页JSP内容
     */
    private static String getAddOrUpdateJspContent(CustomTableInfo tableInfo) {
        StringBuilder content = new StringBuilder();
        
        content.append("<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>")
               .append("\n<!DOCTYPE html>")
               .append("\n<html lang=\"zh-CN\">")
               .append("\n<head>")
               .append("\n    <meta charset=\"UTF-8\">")
               .append("\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">")
               .append("\n    <title>").append(tableInfo.getComment() != null ? tableInfo.getComment() : tableInfo.getName()).append("${empty bean.id ? '新增' : '编辑'}").append("</title>")
               .append("\n    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/css/bootstrap.min.css\" rel=\"stylesheet\">")
               .append("\n    <script src=\"https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js\"></script>")
               .append("\n    <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@3.3.7/dist/js/bootstrap.min.js\"></script>")
               .append("\n</head>")
               .append("\n<body>")
               .append("\n    <div class=\"container\">")
               .append("\n        <h1>").append(tableInfo.getComment() != null ? tableInfo.getComment() : tableInfo.getName()).append("${empty bean.id ? '新增' : '编辑'}").append("</h1>")
               .append("\n        <a href=\"list.jsp\" class=\"btn btn-default\">返回列表</a>")
               .append("\n        <form class=\"form-horizontal\" method=\"post\" action=\"save\">")
               .append("\n            <input type=\"hidden\" name=\"id\" value=\"${bean.id}\">");
        
        // 生成表单字段
        for (CustomTableField field : tableInfo.getFields()) {
            if (field.getName().equals("id") || field.getName().equals("status") || field.getName().equals("create_id")
                || field.getName().equals("create_time") || field.getName().equals("update_time") || field.getName().equals("update_id")) {
                continue;
            }
            
            String fieldName = getHumpStr(field.getName());
            String fieldComment = field.getComment() != null ? field.getComment() : field.getName();
            
            content.append("\n            <div class=\"form-group\">")
                   .append("\n                <label for=\"").append(fieldName).append("\" class=\"col-sm-2 control-label\">").append(fieldComment).append("：</label>")
                   .append("\n                <div class=\"col-sm-4\">")
                   .append("\n                    <input type=\"text\" name=\"").append(fieldName).append("\" id=\"").append(fieldName).append("\" class=\"form-control\" value=\"${bean.").append(fieldName).append("}\">")
                   .append("\n                </div>")
                   .append("\n            </div>");
        }
        
        content.append("\n            <div class=\"form-group\">")
               .append("\n                <div class=\"col-sm-offset-2 col-sm-10\">")
               .append("\n                    <button type=\"submit\" class=\"btn btn-primary\">保存</button>")
               .append("\n                    <button type=\"reset\" class=\"btn btn-default\">重置</button>")
               .append("\n                </div>")
               .append("\n            </div>")
               .append("\n        </form>")
               .append("\n    </div>")
               .append("\n</body>")
               .append("\n</html>");
        
        return content.toString();
    }
    
    /**
     * 写入文件
     */
    private static void writeFile(String filePath, String content) throws Exception {
        FileWriter writer = new FileWriter(filePath, "UTF-8");
        writer.write(content);
    }
    
    /**
     * 字符串首字母大写
     */
    private static String capitalizeFirstLetter(String str) {
        if (str == null || str.isEmpty()) {
            return str;
        }
        return str.substring(0, 1).toUpperCase() + str.substring(1);
    }
    
    /**
     * 下划线转驼峰命名
     */
    private static String getHumpStr(String str) {
        if (str == null || str.isEmpty()) {
            return str;
        }
        
        StringBuilder sb = new StringBuilder();
        boolean isUnderscore = false;
        
        for (char c : str.toCharArray()) {
            if (c == '_') {
                isUnderscore = true;
            } else {
                if (isUnderscore) {
                    sb.append(Character.toUpperCase(c));
                    isUnderscore = false;
                } else {
                    sb.append(c);
                }
            }
        }
        
        return sb.toString();
    }
    
    /**
     * 自定义表信息类
     */
    private static class CustomTableInfo {
        private String name;
        private String comment;
        private String entityPath;
        private List<CustomTableField> fields;
        
        public String getName() {
            return name;
        }
        
        public void setName(String name) {
            this.name = name;
        }
        
        public String getComment() {
            return comment;
        }
        
        public void setComment(String comment) {
            this.comment = comment;
        }
        
        public String getEntityPath() {
            return entityPath;
        }
        
        public void setEntityPath(String entityPath) {
            this.entityPath = entityPath;
        }
        
        public List<CustomTableField> getFields() {
            return fields;
        }
        
        public void setFields(List<CustomTableField> fields) {
            this.fields = fields;
        }
    }
    
    /**
     * 自定义表字段信息类
     */
    private static class CustomTableField {
        private String name;
        private String comment;
        private String type;
        private boolean nullable;
        
        public String getName() {
            return name;
        }
        
        public void setName(String name) {
            this.name = name;
        }
        
        public String getComment() {
            return comment;
        }
        
        public void setComment(String comment) {
            this.comment = comment;
        }
        
        public String getType() {
            return type;
        }
        
        public void setType(String type) {
            this.type = type;
        }
        
        public boolean isNullable() {
            return nullable;
        }
        
        public void setNullable(boolean nullable) {
            this.nullable = nullable;
        }
    }
}