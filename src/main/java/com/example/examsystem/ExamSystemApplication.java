package com.example.examsystem;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

@SpringBootApplication
@MapperScan("com.example.examsystem.mapper")
public class ExamSystemApplication {

    public static void main(String[] args) {
        SpringApplication.run(ExamSystemApplication.class, args);  
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
    
    @Bean
    public ApplicationRunner applicationRunner(@Value("${server.port}") String port,
                                             @Value("${server.servlet.context-path}") String contextPath) {
        return args -> {
            System.out.println("\n================ 考试系统启动成功 ================");
            System.out.println("应用地址: http://localhost:" + port + contextPath);
            System.out.println("登录页面: http://localhost:" + port + contextPath + "/login");
            System.out.println("注册页面: http://localhost:" + port + contextPath + "/register");
            System.out.println("API文档: http://localhost:" + port + contextPath + "/swagger-ui.html");
            System.out.println("=================================================\n");
        };
    }
}
