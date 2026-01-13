package com.example.examsystem.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * 登录控制器
 */
@Controller
public class LoginController {

    /**
     * 登录页面
     */
    @GetMapping("/login")
    public String login(Model model, @RequestParam(value = "error", required = false) String error,
                       @RequestParam(value = "logout", required = false) String logout) {
        
        // 添加系统信息到登录页面
        model.addAttribute("sitename", "考试系统");
        model.addAttribute("copyright", "© 2024 考试系统");
        model.addAttribute("servicephone", "400-123-4567");
        
        // 处理错误信息
        if (error != null) {
            model.addAttribute("error", "用户名或密码错误");
        }
        
        // 处理退出登录提示
        if (logout != null) {
            model.addAttribute("message", "您已成功退出登录");
        }
        
        return "login"; // 返回login.jsp
    }

    /**
     * 首页重定向到登录页
     */
    @GetMapping("/")
    public String index() {
        return "redirect:/login"; // 重定向到登录页面
    }
}
