package com.example.examsystem.config;

import com.baomidou.mybatisplus.generator.config.*;
import com.baomidou.mybatisplus.generator.config.po.TableInfo;
import com.baomidou.mybatisplus.generator.config.rules.DateType;
import com.baomidou.mybatisplus.generator.config.rules.NamingStrategy;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;

import java.util.Collections;
import java.util.List;

@Configuration
public class GeneratorConfig {

    @Value("${spring.datasource.url}")
    private String url;

    @Value("${spring.datasource.username}")
    private String username;

    @Value("${spring.datasource.password}")
    private String password;

    @Value("${spring.datasource.driver-class-name}")
    private String driverClassName;

    /**
     * 全局配置
     */
    public GlobalConfig getGlobalConfig(String outputDir) {
        return new GlobalConfig.Builder()
                .outputDir(outputDir)
                .author("Code Generator")
                .enableSwagger()
                .dateType(DateType.ONLY_DATE)
                .commentDate("yyyy-MM-dd")
                .disableOpenDir()
                .build();
    }

    /**
     * 数据源配置
     */
    public DataSourceConfig getDataSourceConfig() {
        return new DataSourceConfig.Builder(url, username, password)
                .build();
    }

    /**
     * 包配置
     */
    public PackageConfig getPackageConfig(String moduleName) {
        return new PackageConfig.Builder()
                .parent("com.example.examsystem")
                .moduleName(moduleName)
                .entity("entity")
                .mapper("mapper")
                .service("service")
                .serviceImpl("service.impl")
                .controller("controller")
                .xml("mapper")
                .build();
    }

    /**
     * 策略配置
     */
    public StrategyConfig getStrategyConfig(List<String> tables, List<String> tablePrefixes) {
        return new StrategyConfig.Builder()
                // 表配置
                .addInclude(tables)
                .addTablePrefix(tablePrefixes.toArray(new String[0]))
                
                // 实体策略配置
                .entityBuilder()
                .enableLombok()
                .enableTableFieldAnnotation()
                .naming(NamingStrategy.underline_to_camel)
                .columnNaming(NamingStrategy.underline_to_camel)
                .addTableFills()
                
                // 服务策略配置
                .serviceBuilder()
                .formatServiceFileName("%sService")
                .formatServiceImplFileName("%sServiceImpl")
                
                // 控制器策略配置
                .controllerBuilder()
                .enableRestStyle()
                .formatFileName("%sController")
                .build();
    }

    /**
     * 模板配置
     */
    public TemplateConfig getTemplateConfig() {
        return new TemplateConfig.Builder()
                // 可以自定义模板路径，如果使用默认模板则不需要配置
                // .entity("templates/entity.java")
                // .mapper("templates/mapper.java")
                // .service("templates/service.java")
                // .serviceImpl("templates/serviceImpl.java")
                // .controller("templates/controller.java")
                // .xml("templates/mapper.xml")
                .build();
    }

    /**
     * 注入配置
     */
    public InjectionConfig getInjectionConfig(String outputDir) {
        return new InjectionConfig.Builder()
                .customMap(Collections.singletonMap("abc", "123")) // 自定义参数
                .build();
    }
}