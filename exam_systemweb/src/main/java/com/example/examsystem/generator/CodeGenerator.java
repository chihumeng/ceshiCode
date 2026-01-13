package com.example.examsystem.generator;

import com.baomidou.mybatisplus.generator.FastAutoGenerator;
import com.baomidou.mybatisplus.generator.config.OutputFile;
import com.baomidou.mybatisplus.generator.engine.VelocityTemplateEngine;

import java.io.File;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/**
 * 代码生成器
 * 用于生成实体类、Mapper、Service、Controller以及JSP页面
 */
public class CodeGenerator {

    // 模块名称
    public final static String MODULE_NAME = "examsystem";
    // 项目根路径
    public final static String PROJECT_PATH = System.getProperty("user.dir");
    // 公共路径
    public final static String COMMON_PATHS = PROJECT_PATH + File.separator;
    // JSP输出目录
    public final static String JSP_OUT_DIR = PROJECT_PATH + File.separator + "src" + File.separator + "main" + File.separator + "webapp" + File.separator + "WEB-INF" + File.separator + "views" + File.separator + MODULE_NAME + File.separator;
    
    // 数据库连接配置
    // 数据库连接字符串
    private final static String JDBC_URL = "jdbc:mysql://localhost:3306/exam_system?useSSL=false&useUnicode=true&characterEncoding=utf-8&zeroDateTimeBehavior=convertToNull&transformedBitIsBoolean=true&serverTimezone=GMT%2B8&nullCatalogMeansCurrent=true&allowPublicKeyRetrieval=true";
    // 数据库用户
    private final static String DB_USER = "root";
    // 数据库密码
    private final static String DB_PASSWORD = "200314";
    
    // 要生成的表名集合
    private final static String[] TABLE_NAMES = {
//"question"
//            "test_table"
//            "category"
            "paper"
    };
    
    // 系统表前缀
    private final static String GLOBAL_PREFIX = "";

    public static void main(String[] args) {
        System.out.println(COMMON_PATHS);
        
        FastAutoGenerator.create(JDBC_URL, DB_USER, DB_PASSWORD)
                .globalConfig(builder -> {
                    builder.author("TraeAI") // 设置作者
                            .fileOverride() // 覆盖已生成文件
                            .disableOpenDir() // 禁止打开输出目录
                            .outputDir(COMMON_PATHS + "src" + File.separator + "main" + File.separator + "java" + File.separator); // 指定输出目录
                })
                .packageConfig(builder -> {
                    builder.parent("com.example") // 设置父包名
                            .moduleName(MODULE_NAME) // 设置父包模块名
                            .mapper("mapper") // Mapper包名
                            .entity("entity") // 实体类包名
                            .service("service") // Service包名
                            .serviceImpl("service.impl") // ServiceImpl包名
                            .controller("controller") // Controller包名
                            .pathInfo(Collections.singletonMap(OutputFile.xml, 
                                    COMMON_PATHS + "src" + File.separator + "main" + File.separator + "resources" + File.separator + "mapper" + File.separator)); // 设置mapperXml生成路径
                })
                .strategyConfig(builder -> {
                    builder.addInclude(TABLE_NAMES) // 设置需要生成的表
                            .addTablePrefix(GLOBAL_PREFIX) // 设置过滤表前缀
                            // 实体类策略配置
                            .entityBuilder()
                            .fileOverride() // 覆盖已生成文件
                            .enableTableFieldAnnotation() // 启用字段注解
                            .enableLombok() // 开启Lombok
                            .disableSerialVersionUID() // 禁用序列化ID
                            .enableChainModel() // 启用链式模型
                            .enableActiveRecord() // 启用ActiveRecord模式
                            .build()
                            // Controller策略配置
                            .controllerBuilder()
                            .enableRestStyle() // 启用REST风格
                            .enableHyphenStyle() // 启用连字符命名
                            .build()
                            // Service策略配置
                            .serviceBuilder()
                            .formatServiceFileName("%sService") // 服务接口命名格式
                            .formatServiceImplFileName("%sServiceImpl") // 服务实现类命名格式
                            .build()
                            // Mapper策略配置
                            .mapperBuilder()
                            .enableBaseResultMap() // 启用基础ResultMap
                            .enableBaseColumnList() // 启用基础ColumnList
                            .formatMapperFileName("%sMapper") // Mapper接口命名格式
                            .formatXmlFileName("%sMapper") // Mapper XML命名格式
                            .build();
                })
                .injectionConfig(consumer -> {
                    Map<String, String> customFile = new HashMap<>();
                    // 可以在这里添加自定义模板文件
                    consumer.customFile(customFile);
                    Map<String, Object> customMap = new HashMap<>();
                    customMap.put("moduleName", MODULE_NAME);
                    consumer.customMap(customMap);
                })
                // 使用增强的Freemarker模板引擎，用于生成JSP页面
                .templateEngine(new EnhanceFreemarkerTemplateEngine())
                // 执行生成
                .execute();

        // 生成JSP页面目录结构
        generateJspPages();
    }

    /**
     * 生成JSP页面目录结构
     */
    private static void generateJspPages() {
        System.out.println("\nJSP页面目录结构生成提示：");
        System.out.println("生成JSP页面的输出目录：" + JSP_OUT_DIR);
        System.out.println("\n请手动创建以下目录结构：");
        
        for (String tableName : TABLE_NAMES) {
            String tableDir = JSP_OUT_DIR + tableName + File.separator;
            System.out.println("- " + tableDir);
            
            // 创建目录
            new File(tableDir).mkdirs();
            
            System.out.println("  - " + tableName + "/list.jsp (列表页)");
            System.out.println("  - " + tableName + "/add.jsp (新增页)");
            System.out.println("  - " + tableName + "/edit.jsp (编辑页)");
            System.out.println("  - " + tableName + "/detail.jsp (详情页)");
        }
        
        System.out.println("\n代码生成完成！");
        System.out.println("请根据实际需求修改生成的代码和JSP页面。");
    }
}