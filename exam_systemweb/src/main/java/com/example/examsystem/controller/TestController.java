package com.example.examsystem.controller;

import com.example.examsystem.entity.Menu;
import com.example.examsystem.service.MenuService;
import com.example.examsystem.service.UserService;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.annotation.Resource;
import java.util.List;

@Controller
@RequestMapping("/test")
public class TestController {

    @Resource
    private MenuService menuService;

    @Resource
    private UserService userService;

    // 测试admin菜单配置
    @GetMapping("/admin/menu")
    public String testAdminMenu(Model model) {
        // 测试获取admin角色的菜单
        List<Menu> adminMenus = menuService.getMenusByRole("admin");
        List<Menu> menuTree = menuService.buildMenuTree(adminMenus);
        
        model.addAttribute("menus", menuTree);
        model.addAttribute("menuCount", adminMenus.size());
        model.addAttribute("role", "admin");
        
        // 检查系统中可用的所有菜单
        List<Menu> allMenus = menuService.list();
        model.addAttribute("allMenus", allMenus);
        model.addAttribute("allMenuCount", allMenus.size());
        
        return "test_menu_check";
    }
}
