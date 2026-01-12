package com.example.examsystem.config;

import com.baomidou.mybatisplus.generator.FastAutoGenerator;
import com.baomidou.mybatisplus.generator.config.DataSourceConfig;
import com.baomidou.mybatisplus.generator.engine.VelocityTemplateEngine;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

public class TestCodeGenerator {

    public static void main(String[] args) {
        // 要生成的表名
        List<String> tables = Arrays.asList("user");
        // 表前缀
        List<String> tablePrefixes = Collections.emptyList();

        // 生成代码
        FastAutoGenerator.create(
                "jdbc:mysql://localhost:3306/exam_system?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai",
                "root",
                "200314")
                .globalConfig(builder -> {
                    builder.author("Test Generator")
                            .outputDir(System.getProperty("user.dir") + "/src/main/java")
                            .enableSwagger()
                            .commentDate("yyyy-MM-dd")
                            .disableOpenDir();
                })
                .packageConfig(builder -> {
                    builder.parent("com.example.examsystem")
                            .entity("entity")
                            .mapper("mapper")
                            .service("service")
                            .serviceImpl("service.impl")
                            .controller("controller")
                            .xml("mapper");
                })
                .strategyConfig(builder -> {
                    builder.addInclude(tables)
                            .addTablePrefix(tablePrefixes.toArray(new String[0]))
                            .entityBuilder()
                                .enableLombok()
                                .enableTableFieldAnnotation()
                                .naming(com.baomidou.mybatisplus.generator.config.rules.NamingStrategy.underline_to_camel)
                                .columnNaming(com.baomidou.mybatisplus.generator.config.rules.NamingStrategy.underline_to_camel)
                            .serviceBuilder()
                                .formatServiceFileName("%sService")
                                .formatServiceImplFileName("%sServiceImpl")
                            .controllerBuilder()
                                .enableRestStyle()
                                .formatFileName("%sController");
                })
                .templateEngine(new VelocityTemplateEngine())
                .execute();

        System.out.println("代码生成完成！");
    }
}