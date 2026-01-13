package com.example.examsystem.config;

import com.example.examsystem.entity.User;
import com.example.examsystem.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.web.authentication.SavedRequestAwareAuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collection;
import java.util.Date;

/**
 * 登录成功处理器
 */
@Component
public class LoginSuccessHandler extends SavedRequestAwareAuthenticationSuccessHandler {

    @Autowired
    private UserService userService;

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response, Authentication authentication) throws ServletException, IOException {

        // 获取当前登录用户的用户名
        String username = authentication.getName();

        // 更新用户的最后登录时间
        User user = userService.findByUsername(username);
        if (user != null) {
            user.setLastLoginTime(new Date());
            userService.updateById(user);
        }

        // 保存用户信息到会话
        request.getSession().setAttribute("user", user);
        request.getSession().setAttribute("username", user.getUsername());

        // 基于用户角色进行跳转
        String redirectUrl = "/admin/index";
        
        // 获取用户角色
        Collection<? extends GrantedAuthority> authorities = authentication.getAuthorities();
        for (GrantedAuthority authority : authorities) {
            String role = authority.getAuthority();
            if (role.equals("ROLE_ADMIN")) {
                redirectUrl = "/admin/index";
                break;
            } else if (role.equals("ROLE_TEACHER")) {
                // 教师角色跳转路径（暂时使用管理员页面，后续可扩展）
                redirectUrl = "/admin/index";
                break;
            } else if (role.equals("ROLE_STUDENT")) {
                // 学生角色跳转路径（暂时使用管理员页面，后续可扩展）
                redirectUrl = "/admin/index";
                break;
            }
        }
        
        // 执行重定向
        response.sendRedirect(request.getContextPath() + redirectUrl);
    }
}