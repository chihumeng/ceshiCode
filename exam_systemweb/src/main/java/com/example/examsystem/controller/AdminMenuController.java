package com.example.examsystem.controller;

import com.example.examsystem.entity.Menu;
import com.example.examsystem.service.MenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/menu")
public class AdminMenuController {

    @Autowired
    private MenuService menuService;

    /**
     * 菜单列表页面
     */
    @GetMapping("/list")
    public String menuList(Model model) {
        List<Menu> menus = menuService.list();
        List<Menu> menuTree = menuService.buildMenuTree(menus);
        model.addAttribute("menus", menuTree);
        model.addAttribute("allMenus", menus);
        return "admin/menu/list";
    }

    /**
     * 添加菜单页面
     */
    @GetMapping("/add")
    public String addMenu(Model model) {
        List<Menu> allMenus = menuService.list();
        model.addAttribute("allMenus", allMenus);
        return "admin/menu/add";
    }

    /**
     * 保存菜单
     */
    @PostMapping("/add")
    public String saveMenu(Menu menu) {
        menuService.save(menu);
        return "redirect:/admin/menu/list";
    }

    /**
     * 编辑菜单页面
     */
    @GetMapping("/edit/{id}")
    public String editMenu(@PathVariable Long id, Model model) {
        Menu menu = menuService.getById(id);
        List<Menu> allMenus = menuService.list();
        model.addAttribute("menu", menu);
        model.addAttribute("allMenus", allMenus);
        return "admin/menu/edit";
    }

    /**
     * 更新菜单
     */
    @PostMapping("/edit")
    public String updateMenu(Menu menu) {
        menuService.updateById(menu);
        return "redirect:/admin/menu/list";
    }

    /**
     * 删除菜单
     */
    @GetMapping("/delete/{id}")
    public String deleteMenu(@PathVariable Long id) {
        menuService.removeById(id);
        return "redirect:/admin/menu/list";
    }
}