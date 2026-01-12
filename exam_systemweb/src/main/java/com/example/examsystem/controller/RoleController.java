package com.example.examsystem.controller;

import com.example.examsystem.entity.Role;
import com.example.examsystem.service.RoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/role")
public class RoleController {

    @Autowired
    private RoleService roleService;

    /**
     * 角色列表页面
     */
    @GetMapping("/list")
    public String roleList(Model model) {
        List<Role> roles = roleService.getAllRoles();
        model.addAttribute("roles", roles);
        return "admin/role/list";
    }

    /**
     * 添加角色页面
     */
    @GetMapping("/add")
    public String addRole() {
        return "admin/role/add";
    }

    /**
     * 保存角色
     */
    @PostMapping("/add")
    public String saveRole(Role role) {
        roleService.saveRole(role);
        return "redirect:/admin/role/list";
    }

    /**
     * 编辑角色页面
     */
    @GetMapping("/edit/{id}")
    public String editRole(@PathVariable Long id, Model model) {
        Role role = roleService.getRoleById(id);
        model.addAttribute("role", role);
        return "admin/role/edit";
    }

    /**
     * 更新角色
     */
    @PostMapping("/edit")
    public String updateRole(Role role) {
        roleService.updateRole(role);
        return "redirect:/admin/role/list";
    }

    /**
     * 删除角色
     */
    @GetMapping("/delete/{id}")
    public String deleteRole(@PathVariable Long id) {
        roleService.deleteRole(id);
        return "redirect:/admin/role/list";
    }
}