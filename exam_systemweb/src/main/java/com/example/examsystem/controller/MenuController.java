package com.example.examsystem.controller;

import com.example.examsystem.entity.Menu;
import com.example.examsystem.service.MenuService;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@ControllerAdvice
public class MenuController {

    @Resource
    private MenuService menuService;

    @ModelAttribute("menus")
    public List<Menu> getMenus() {
        // 获取当前登录用户的角色
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        if (principal instanceof UserDetails) {
            UserDetails userDetails = (UserDetails) principal;
            // 提取用户的第一个角色（项目中一个用户可能只有一个角色）
            Optional<? extends GrantedAuthority> authority = userDetails.getAuthorities().stream().findFirst();
            if (authority.isPresent()) {
                String roleName = authority.get().getAuthority();
                // 去除"ROLE_"前缀，获取实际角色名
                String role = roleName.substring(5).toLowerCase();
                // 获取该角色的菜单列表
                List<Menu> menus = menuService.getMenusByRole(role);
                // 构建菜单树
                return menuService.buildMenuTree(menus);
            }
        }
        // 如果未登录或无法获取角色，返回空菜单列表
        return new ArrayList<>();
    }
}
