package com.example.examsystem.controller;

import com.example.examsystem.entity.Menu;
import com.example.examsystem.entity.Role;
import com.example.examsystem.service.MenuService;
import com.example.examsystem.service.RoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/permission")
public class PermissionController {

    @Autowired
    private RoleService roleService;

    @Autowired
    private MenuService menuService;

    /**
     * 权限分配列表页面
     */
    @GetMapping("/list")
    public String permissionList(Model model) {
        List<Role> roles = roleService.getAllRoles();
        model.addAttribute("roles", roles);
        return "admin/permission/list";
    }

    /**
     * 权限分配页面
     */
    @GetMapping("/assign/{roleId}")
    public String assignPermission(@PathVariable Long roleId, Model model) {
        // 获取角色信息
        Role role = roleService.getRoleById(roleId);
        // 获取所有菜单
        List<Menu> allMenus = menuService.list();
        // 获取角色已分配的菜单
        List<Menu> roleMenus = menuService.getMenusByRole(role.getCode().substring(5).toLowerCase());
        
        model.addAttribute("role", role);
        model.addAttribute("allMenus", allMenus);
        model.addAttribute("roleMenus", roleMenus);
        return "admin/permission/assign";
    }

    /**
     * 保存权限分配
     */
    @PostMapping("/assign")
    public String savePermission(@RequestParam Long roleId, @RequestParam(required = false) List<Long> menuIds) {
        // 获取角色信息
        Role role = roleService.getRoleById(roleId);
        
        // 更新所有菜单的角色权限
        List<Menu> allMenus = menuService.list();
        for (Menu menu : allMenus) {
            String roles = menu.getRoles();
            
            // 移除该角色的权限
            if (roles != null && roles.contains(role.getCode())) {
                roles = roles.replace(role.getCode() + ",", "")
                            .replace("," + role.getCode(), "")
                            .replace(role.getCode(), "");
                menu.setRoles(roles);
            }
        }
        
        // 为选中的菜单添加该角色的权限
        if (menuIds != null && !menuIds.isEmpty()) {
            for (Long menuId : menuIds) {
                Menu menu = menuService.getById(menuId);
                String roles = menu.getRoles();
                
                if (roles == null || roles.isEmpty()) {
                    roles = role.getCode();
                } else if (!roles.contains(role.getCode())) {
                    roles += "," + role.getCode();
                }
                
                menu.setRoles(roles);
                menuService.updateById(menu);
            }
        }
        
        return "redirect:/admin/permission/list";
    }
}