package com.example.examsystem.config;

import com.baomidou.mybatisplus.generator.FastAutoGenerator;
import com.baomidou.mybatisplus.generator.config.OutputFile;
import com.baomidou.mybatisplus.generator.config.rules.NamingStrategy;
import com.baomidou.mybatisplus.generator.engine.VelocityTemplateEngine;

import java.io.*;
import java.sql.*;
import java.util.*;

public class CodeGenerator {

    // 数据库连接配置
    private final static String jdbcUrl = "jdbc:mysql://localhost:3306/exam_system?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai";
    private final static String dbuser = "root";
    private final static String dbpassword = "200314";

    // 代码生成配置
    private final static String[] tableNames = new String[]{
            "user", "role", "permission" // 表名集合，可多个表
    };
    private final static String globalPrefix = ""; // 系统表前缀
    public final static String moduleName = "chm"; // 对应模块名

    // 输出目录配置
    public final static String outputDir = System.getProperty("user.dir") + File.separator + "src" + File.separator + "main" + File.separator + "java" + File.separator;
    public final static String xmlOutputDir = System.getProperty("user.dir") + File.separator + "src" + File.separator + "main" + File.separator + "resources" + File.separator + "mapper" + File.separator;
    public final static String jspOutputDir = System.getProperty("user.dir") + File.separator + "src" + File.separator + "main" + File.separator + "webapp" + File.separator + "WEB-INF" + File.separator + "views" + File.separator + moduleName + File.separator;

    // 数据库字段信息类
    public static class FieldInfo {
        private String name;
        private String comment;
        private String type;

        public FieldInfo(String name, String comment, String type) {
            this.name = name;
            this.comment = comment;
            this.type = type;
        }

        public String getName() { return name; }
        public String getComment() { return comment; }
        public String getType() { return type; }
    }

    // 获取数据库表字段信息
    public static List<FieldInfo> getTableFields(String tableName) throws Exception {
        List<FieldInfo> fields = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcUrl, dbuser, dbpassword);

            String sql = "SELECT COLUMN_NAME, COLUMN_COMMENT, DATA_TYPE FROM information_schema.columns WHERE table_schema = 'exam_system' AND table_name = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, tableName);
            rs = ps.executeQuery();

            while (rs.next()) {
                String name = rs.getString("COLUMN_NAME");
                String comment = rs.getString("COLUMN_COMMENT");
                String type = rs.getString("DATA_TYPE");
                
                // 跳过id字段
                if (!"id".equals(name)) {
                    fields.add(new FieldInfo(name, comment, type));
                }
            }
        } finally {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        }

        return fields;
    }

    // 生成列表页面
    public static void generateListPage(String tableName) throws Exception {
        String entityName = tableName.substring(0, 1).toUpperCase() + tableName.substring(1);
        String lowerEntityName = entityName.toLowerCase();
        List<FieldInfo> fields = getTableFields(tableName);

        StringBuilder jspContent = new StringBuilder();
        jspContent.append("<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>")
                .append("<%@ taglib prefix=\"c\" uri=\"http://java.sun.com/jsp/jstl/core\" %>")
                .append("<jsp:include page=\"/WEB-INF/views/common/header.jsp\">")
                .append("    <jsp:param name=\"pageTitle\" value=\"").append(tableName).append("列表\" />")
                .append("</jsp:include>")
                .append("\n<div class=\"container mt-5\">")
                .append("    <h1 class=\"mb-4\">").append(tableName).append("列表</h1>")
                .append("    <div class=\"mb-3\">")
                .append("        <a href=\"${pageContext.request.contextPath}/").append(moduleName).append("/").append(lowerEntityName).append("/add\" class=\"btn btn-primary\">添加").append(entityName).append("</a>")
                .append("    </div>")
                .append("    <div class=\"card\">")
                .append("        <div class=\"card-body\">")
                .append("            <table class=\"table table-striped\">")
                .append("                <thead>")
                .append("                    <tr>")
                .append("                        <th>ID</th>");

        for (FieldInfo field : fields) {
            jspContent.append("                        <th>").append(field.comment).append("</th>");
        }

        jspContent.append("                        <th>操作</th>")
                .append("                    </tr>")
                .append("                </thead>")
                .append("                <tbody>")
                .append("                    <c:forEach items=\"${list}\" var=\"item\">")
                .append("                        <tr>")
                .append("                            <td>${item.id}</td>");

        for (FieldInfo field : fields) {
            jspContent.append("                            <td>${item[").append(field.name).append("]}</td>");
        }

        jspContent.append("                            <td>")
                .append("                                <a href=\"${pageContext.request.contextPath}/").append(moduleName).append("/").append(lowerEntityName).append("/edit/${item.id}\" class=\"btn btn-sm btn-info\">编辑</a>")
                .append("                                <a href=\"${pageContext.request.contextPath}/").append(moduleName).append("/").append(lowerEntityName).append("/delete/${item.id}\" class=\"btn btn-sm btn-danger\" onclick=\"return confirm('确定要删除吗？')\">删除</a>")
                .append("                            </td>")
                .append("                        </tr>")
                .append("                    </c:forEach>")
                .append("                </tbody>")
                .append("            </table>")
                .append("        </div>")
                .append("    </div>")
                .append("</div>");

        String outputFileName = jspOutputDir + lowerEntityName + "List.jsp";
        writeToFile(outputFileName, jspContent.toString());
        System.out.println("生成JSP列表页面：" + outputFileName);
    }

    // 生成添加页面
    public static void generateAddPage(String tableName) throws Exception {
        String entityName = tableName.substring(0, 1).toUpperCase() + tableName.substring(1);
        String lowerEntityName = entityName.toLowerCase();
        List<FieldInfo> fields = getTableFields(tableName);

        StringBuilder jspContent = new StringBuilder();
        jspContent.append("<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>")
                .append("<jsp:include page=\"/WEB-INF/views/common/header.jsp\">")
                .append("    <jsp:param name=\"pageTitle\" value=\"添加").append(tableName).append("\" />")
                .append("</jsp:include>")
                .append("\n<div class=\"container mt-5\">")
                .append("    <h1 class=\"mb-4\">添加").append(tableName).append("</h1>")
                .append("    <div class=\"card\">")
                .append("        <div class=\"card-body\">")
                .append("            <form action=\"${pageContext.request.contextPath}/").append(moduleName).append("/").append(lowerEntityName).append("/add\" method=\"post\">");

        for (FieldInfo field : fields) {
            jspContent.append("                <div class=\"mb-3 row\">")
                    .append("                    <label for=\"").append(field.name).append("\" class=\"col-sm-2 col-form-label\">").append(field.comment).append("：</label>")
                    .append("                    <div class=\"col-sm-10\">")
                    .append("                        <input type=\"text\" class=\"form-control\" id=\"").append(field.name).append("\" name=\"").append(field.name).append("\" required>")
                    .append("                    </div>")
                .append("                </div>");
        }

        jspContent.append("                <div class=\"mb-3 row\">")
                .append("                    <div class=\"col-sm-10 offset-sm-2\">")
                .append("                        <button type=\"submit\" class=\"btn btn-primary\">保存</button>")
                .append("                        <a href=\"${pageContext.request.contextPath}/").append(moduleName).append("/").append(lowerEntityName).append("/list\" class=\"btn btn-secondary\">取消</a>")
                .append("                    </div>")
                .append("                </div>")
                .append("            </form>")
                .append("        </div>")
                .append("    </div>")
                .append("</div>");

        String outputFileName = jspOutputDir + lowerEntityName + "Add.jsp";
        writeToFile(outputFileName, jspContent.toString());
        System.out.println("生成JSP添加页面：" + outputFileName);
    }

    // 生成编辑页面
    public static void generateEditPage(String tableName) throws Exception {
        String entityName = tableName.substring(0, 1).toUpperCase() + tableName.substring(1);
        String lowerEntityName = entityName.toLowerCase();
        List<FieldInfo> fields = getTableFields(tableName);

        StringBuilder jspContent = new StringBuilder();
        jspContent.append("<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>")
                .append("<jsp:include page=\"/WEB-INF/views/common/header.jsp\">")
                .append("    <jsp:param name=\"pageTitle\" value=\"编辑").append(tableName).append("\" />")
                .append("</jsp:include>")
                .append("\n<div class=\"container mt-5\">")
                .append("    <h1 class=\"mb-4\">编辑").append(tableName).append("</h1>")
                .append("    <div class=\"card\">")
                .append("        <div class=\"card-body\">")
                .append("            <form action=\"${pageContext.request.contextPath}/").append(moduleName).append("/").append(lowerEntityName).append("/update\" method=\"post\">")
                .append("                <input type=\"hidden\" name=\"id\" value=\"${entity.id}\">");

        for (FieldInfo field : fields) {
            jspContent.append("                <div class=\"mb-3 row\">")
                    .append("                    <label for=\"").append(field.name).append("\" class=\"col-sm-2 col-form-label\">").append(field.comment).append("：</label>")
                    .append("                    <div class=\"col-sm-10\">")
                    .append("                        <input type=\"text\" class=\"form-control\" id=\"").append(field.name).append("\" name=\"").append(field.name).append("\" value=\"${entity[").append(field.name).append("}]\" required>")
                    .append("                    </div>")
                .append("                </div>");
        }

        jspContent.append("                <div class=\"mb-3 row\">")
                .append("                    <div class=\"col-sm-10 offset-sm-2\">")
                .append("                        <button type=\"submit\" class=\"btn btn-primary\">更新</button>")
                .append("                        <a href=\"${pageContext.request.contextPath}/").append(moduleName).append("/").append(lowerEntityName).append("/list\" class=\"btn btn-secondary\">取消</a>")
                .append("                    </div>")
                .append("                </div>")
                .append("            </form>")
                .append("        </div>")
                .append("    </div>")
                .append("</div>");

        String outputFileName = jspOutputDir + lowerEntityName + "Edit.jsp";
        writeToFile(outputFileName, jspContent.toString());
        System.out.println("生成JSP编辑页面：" + outputFileName);
    }

    // 生成JSP页面
    public static void generateJspPages(String tableName) throws Exception {
        generateListPage(tableName);
        generateAddPage(tableName);
        generateEditPage(tableName);
    }

    // 写入文件
    public static void writeToFile(String fileName, String content) throws Exception {
        File file = new File(fileName);
        File parentDir = file.getParentFile();
        if (!parentDir.exists()) {
            parentDir.mkdirs();
        }
        FileWriter writer = new FileWriter(file, false);
        writer.write(content);
        writer.close();
    }

    public static void main(String[] args) {
        // 打印输出目录
        System.out.println("Java Output Directory: " + outputDir);
        System.out.println("XML Output Directory: " + xmlOutputDir);

        // 生成代码
        FastAutoGenerator.create(
                jdbcUrl,
                dbuser,
                dbpassword
        )
                .globalConfig(builder -> {
                    builder.author("Code Generator") // 设置作者
                            .fileOverride() // 覆盖已生成文件
                            .disableOpenDir() // 生成后不打开目录
                            .commentDate("yyyy-MM-dd") // 设置注释日期格式
                            .outputDir(outputDir); // 指定输出目录
                })
                .packageConfig(builder -> {
                    builder.parent("com.example.examsystem") // 设置父包名
                            .moduleName(moduleName) // 设置模块名
                            .entity("entity") // 设置实体类包名
                            .mapper("mapper") // 设置Mapper接口包名
                            .service("service") // 设置Service接口包名
                            .serviceImpl("service.impl") // 设置Service实现类包名
                            .controller("controller") // 设置Controller包名
                            .pathInfo(Collections.singletonMap(OutputFile.xml, xmlOutputDir)); // 设置Mapper XML生成路径
                })
                .strategyConfig(builder -> {
                    builder.addInclude(tableNames) // 设置需要生成的表
                            .addTablePrefix(globalPrefix) // 设置过滤表前缀
                            .entityBuilder()
                                .enableLombok() // 启用Lombok
                                .enableTableFieldAnnotation() // 启用表字段注解
                                .naming(NamingStrategy.underline_to_camel) // 表名转驼峰命名
                                .columnNaming(NamingStrategy.underline_to_camel) // 列名转驼峰命名
                                .disableSerialVersionUID() // 禁用序列化ID
                            .serviceBuilder()
                                .formatServiceFileName("%sService") // 服务层接口名格式
                                .formatServiceImplFileName("%sServiceImpl") // 服务层实现类名格式
                            .controllerBuilder()
                                .enableRestStyle() // 启用REST风格
                                .formatFileName("%sController"); // 控制器类名格式
                })
                .injectionConfig(consumer -> {
                    Map<String, Object> customMap = new HashMap<>();
                    customMap.put("moduleName", moduleName);
                    consumer.customMap(customMap);
                })
                .templateEngine(new VelocityTemplateEngine()) // 使用Velocity模板引擎
                .execute();

        System.out.println("Java代码生成完成！");

        // 生成JSP页面
        try {
            for (String tableName : tableNames) {
                generateJspPages(tableName);
            }
            System.out.println("JSP页面生成完成！");
        } catch (Exception e) {
            System.err.println("生成JSP页面时出错：" + e.getMessage());
            e.printStackTrace();
        }
    }
}