package com.example.examsystem.config;

import com.example.examsystem.entity.Menu;
import com.example.examsystem.service.MenuService;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import javax.annotation.Resource;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Configuration
@EnableWebSecurity
public class SecurityConfig extends WebSecurityConfigurerAdapter {
    
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Resource
    private UserDetailsService userDetailsService;
    
    @Resource
    private MenuService menuService;

    @Override
    protected void configure(AuthenticationManagerBuilder auth) throws Exception {
        auth.userDetailsService(userDetailsService).passwordEncoder(passwordEncoder());
    }

    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http
                .authorizeRequests()
                .antMatchers("/login", "/register", "/static/**", "/swagger-ui/**", "/v3/api-docs/**").permitAll()
                .antMatchers("/").authenticated()
                .and()
                .formLogin()
                .loginPage("/login")
                .defaultSuccessUrl("/")
                .failureHandler(new CustomAuthenticationFailureHandler())
                .permitAll()
                .and()
                .rememberMe()
                .tokenValiditySeconds(604800) // 7天有效期
                .and()
                .logout()
                .logoutUrl("/logout")
                .logoutSuccessUrl("/login?logout")
                .permitAll()
                .and()
                .csrf().disable();
        
        // 动态权限配置
        List<Menu> menus = menuService.list();
        for (Menu menu : menus) {
            if (menu.getStatus() == 1 && menu.getPath() != null && !menu.getPath().isEmpty() && menu.getRoles() != null) {
                String[] roles = menu.getRoles().split(",");
                // 去掉ROLE_前缀，因为hasAnyRole会自动添加
                for (int i = 0; i < roles.length; i++) {
                    if (roles[i].startsWith("ROLE_")) {
                        roles[i] = roles[i].substring(5);
                    }
                }
                http.authorizeRequests().antMatchers(menu.getPath()).hasAnyRole(roles);
            }
        }
        
        // 最后添加默认规则
        http.authorizeRequests().anyRequest().authenticated();
    }
}
