package com.example.examsystem.controller;

import com.example.examsystem.entity.Category;
import com.example.examsystem.service.CategoryService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@Controller
@RequestMapping("/admin/category")
public class CategoryController {

    @Resource
    private CategoryService categoryService;

    // 分类列表页面
    @GetMapping("/list")
    public String list(Model model) {
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("categories", categories);
        return "admin/category/list";
    }

    // 添加分类页面
    @GetMapping("/add")
    public String add(Model model) {
        // 获取所有一级分类作为父分类选项
        List<Category> parentCategories = categoryService.getCategoriesByParentId(0L);
        model.addAttribute("parentCategories", parentCategories);
        return "admin/category/add";
    }

    // 添加分类提交
    @PostMapping("/add")
    public String add(Category category) {
        categoryService.addCategory(category);
        return "redirect:/admin/category/list";
    }

    // 编辑分类页面
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model) {
        Category category = categoryService.getById(id);
        // 获取所有一级分类作为父分类选项
        List<Category> parentCategories = categoryService.getCategoriesByParentId(0L);
        model.addAttribute("category", category);
        model.addAttribute("parentCategories", parentCategories);
        return "admin/category/edit";
    }

    // 编辑分类提交
    @PostMapping("/edit")
    public String edit(Category category) {
        categoryService.updateCategory(category);
        return "redirect:/admin/category/list";
    }

    // 删除分类
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id) {
        if (categoryService.deleteCategory(id)) {
            return "redirect:/admin/category/list";
        } else {
            return "redirect:/admin/category/list?error=该分类下有子分类，无法删除";
        }
    }
}
