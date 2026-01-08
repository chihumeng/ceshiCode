package com.example.examsystem.controller;

import com.example.examsystem.entity.User;
import com.example.examsystem.service.UserService;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@Controller
public class UserController {

    @Resource
    private UserService userService;

    @Resource
    private PasswordEncoder passwordEncoder;

    // 登录页面
    @GetMapping("/login")
    public String login(@RequestParam(value = "error", required = false) String error,
                       @RequestParam(value = "logout", required = false) String logout,
                       Model model) {
        if (error != null) {
            model.addAttribute("error", "用户名或密码错误");
        }
        if (logout != null) {
            model.addAttribute("logout", true);
        }
        return "login";
    }

    // 注册页面
    @GetMapping("/register")
    public String register() {
        return "register";
    }

    // 注册提交
    @PostMapping("/register")
    public String register(User user, Model model) {
        if (userService.register(user)) {
            return "redirect:/login";
        } else {
            model.addAttribute("error", "用户名或邮箱已存在");
            return "register";
        }
    }

    // 首页
    @GetMapping("/")
    public String index(Model model) {
        // 获取当前登录用户
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        if (principal instanceof UserDetails) {
            String username = ((UserDetails) principal).getUsername();
            User user = userService.findByUsername(username);
            model.addAttribute("user", user);
        }
        return "index";
    }

    // 用户信息页面
    @GetMapping("/user/profile")
    public String profile(Model model) {
        // 获取当前登录用户
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = ((UserDetails) principal).getUsername();
        User user = userService.findByUsername(username);
        model.addAttribute("user", user);
        return "user_profile";
    }

    // 更新用户信息
    @PostMapping("/user/profile/update")
    public String updateProfile(User user) {
        userService.updateUser(user);
        return "redirect:/user/profile";
    }

    // 密码修改页面
    @GetMapping("/user/password")
    public String password() {
        return "user_password";
    }

    // 密码修改提交
    @PostMapping("/user/password/update")
    public String updatePassword(@RequestParam("oldPassword") String oldPassword,
                                 @RequestParam("newPassword") String newPassword,
                                 @RequestParam("confirmPassword") String confirmPassword,
                                 Model model) {
        // 验证新密码和确认密码是否一致
        if (!newPassword.equals(confirmPassword)) {
            model.addAttribute("error", "新密码和确认密码不一致");
            return "user_password";
        }

        // 获取当前登录用户
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        String username = ((UserDetails) principal).getUsername();
        User user = userService.findByUsername(username);

        // 验证旧密码是否正确
        if (!passwordEncoder.matches(oldPassword, user.getPassword())) {
            model.addAttribute("error", "旧密码错误");
            return "user_password";
        }

        // 更新密码
        userService.resetPassword(user.getId(), newPassword);
        return "redirect:/logout";
    }
}
