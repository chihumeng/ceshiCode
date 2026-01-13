package com.example.examsystem;

import com.example.examsystem.entity.User;
import com.example.examsystem.service.UserService;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import javax.annotation.Resource;
import java.util.Date;

@SpringBootApplication
@MapperScan("com.example.examsystem.mapper")
@EnableCaching
public class ExamSystemApplication {

    public static void main(String[] args) {
        SpringApplication.run(ExamSystemApplication.class, args);  
    }

    @Resource
    private UserService userService;

    @Resource
    private PasswordEncoder passwordEncoder;

    @Bean
    public ApplicationRunner applicationRunner(@Value("${server.port}") String port,
                                             @Value("${server.servlet.context-path}") String contextPath) {
        return args -> {
            // 初始化管理员用户
            User adminUser = userService.findByUsername("admin");
            if (adminUser == null) {
                User newAdmin = new User();
                newAdmin.setUsername("admin");
                newAdmin.setPassword(passwordEncoder.encode("123456"));
                newAdmin.setEmail("admin@example.com");
                newAdmin.setRealName("系统管理员");
                newAdmin.setPhone("13800138000");
                newAdmin.setRole("admin");
                newAdmin.setStatus(1);
                newAdmin.setCreateTime(new Date());
                newAdmin.setUpdateTime(new Date());
                userService.save(newAdmin);
                System.out.println("管理员用户初始化成功: admin/123456");
            } else {
                // 确保管理员密码为123456并规范角色格式
                adminUser.setPassword(passwordEncoder.encode("123456"));
                if (adminUser.getRole().startsWith("ROLE_")) {
                    adminUser.setRole(adminUser.getRole().substring(5));
                }
                adminUser.setUpdateTime(new Date());
                userService.updateById(adminUser);
                System.out.println("管理员用户密码已重置为: 123456");
            }

            System.out.println("\n================ 考试系统启动成功 ================");
            System.out.println("应用地址: http://localhost:" + port + contextPath);
            System.out.println("登录页面: http://localhost:" + port + contextPath + "/login");
            System.out.println("注册页面: http://localhost:" + port + contextPath + "/register");
            System.out.println("API文档: http://localhost:" + port + contextPath + "/swagger-ui.html");
            System.out.println("=================================================\n");
        };
    }
}