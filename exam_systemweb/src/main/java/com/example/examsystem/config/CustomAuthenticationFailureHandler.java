package com.example.examsystem.config;

import org.springframework.security.authentication.AccountExpiredException;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.DisabledException;
import org.springframework.security.authentication.LockedException;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.web.authentication.SimpleUrlAuthenticationFailureHandler;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class CustomAuthenticationFailureHandler extends SimpleUrlAuthenticationFailureHandler {

    public CustomAuthenticationFailureHandler() {
        // 设置登录失败后的默认跳转页面
        super("/login?error");
    }

    @Override
    public void onAuthenticationFailure(HttpServletRequest request, HttpServletResponse response, AuthenticationException exception) throws IOException, ServletException {
        String errorMessage = "用户名或密码错误";
        
        // 根据不同的异常类型设置不同的错误信息
        if (exception instanceof UsernameNotFoundException) {
            errorMessage = ((UsernameNotFoundException) exception).getMessage();
        } else if (exception instanceof BadCredentialsException) {
            errorMessage = "用户名或密码错误";
        } else if (exception instanceof LockedException) {
            errorMessage = "账号已被锁定";
        } else if (exception instanceof DisabledException) {
            errorMessage = "账号已被禁用";
        } else if (exception instanceof AccountExpiredException) {
            errorMessage = "账号已过期";
        }
        
        // 将错误信息存储到请求属性中
        request.setAttribute("error", errorMessage);
        
        // 调用父类方法进行跳转
        super.onAuthenticationFailure(request, response, exception);
    }
}