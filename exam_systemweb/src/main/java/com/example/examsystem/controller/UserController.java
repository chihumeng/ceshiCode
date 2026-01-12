package com.example.examsystem.controller;

import com.example.examsystem.entity.Menu;
import com.example.examsystem.entity.User;
import com.example.examsystem.service.MenuService;
import com.example.examsystem.service.UserService;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import javax.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;
import java.util.ArrayList;

@Controller
public class UserController {

    @Resource
    private UserService userService;

    @Resource
    private PasswordEncoder passwordEncoder;

    @Resource
    private MenuService menuService;

    // 登录页面
    @GetMapping("/login")
    public String login(@RequestParam(value = "error", required = false) String error,
                       @RequestParam(value = "logout", required = false) String logout,
                       HttpServletRequest request,
                       Model model) {
        if (error != null) {
            // 从请求属性中获取错误信息，如果没有则使用默认错误信息
            Object errorMessage = request.getAttribute("error");
            model.addAttribute("error", errorMessage != null ? errorMessage : "用户名或密码错误");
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
            
            // 根据角色进行不同的页面跳转
            String role = user.getRole().toLowerCase();
            if (role.contains("student") || role.contains("role_student")) {
                // 学生跳转到学生仪表板
                return "redirect:/student/dashboard";
            }
            // 管理员和教师继续执行，显示主页面和完整菜单
            
            // 默认跳转到系统首页
            model.addAttribute("user", user);
            
            // 获取当前用户的菜单
            List<Menu> menus = menuService.getMenusByRole(user.getRole());
            List<Menu> menuTree = menuService.buildMenuTree(menus);
            model.addAttribute("menus", menuTree);
        } else {
            // 处理匿名用户或其他情况
            model.addAttribute("menus", new ArrayList<>());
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
    
    // 管理员用户列表页面
    @GetMapping("/admin/user/list")
    public String adminUserList(Model model) {
        List<User> users = userService.list();
        model.addAttribute("users", users);
        return "admin/user/list";
    }
    
    // 管理员编辑用户页面
    @GetMapping("/admin/user/edit/{id}")
    public String adminEditUser(@PathVariable("id") Long id, Model model) {
        User user = userService.getById(id);
        model.addAttribute("user", user);
        return "admin/user/edit";
    }
    
    // 管理员编辑用户提交
    @PostMapping("/admin/user/edit")
    public String adminEditUserSubmit(User user) {
        userService.updateUser(user);
        return "redirect:/admin/user/list";
    }
    
    // 管理员删除用户
    @GetMapping("/admin/user/delete/{id}")
    public String adminDeleteUser(@PathVariable("id") Long id) {
        userService.removeById(id);
        return "redirect:/admin/user/list";
    }
    
    // 管理员重置用户密码
    @GetMapping("/admin/user/resetPassword/{id}")
    public String adminResetPassword(@PathVariable("id") Long id) {
        // 默认密码设置为123456
        userService.resetPassword(id, "123456");
        return "redirect:/admin/user/list";
    }
}
