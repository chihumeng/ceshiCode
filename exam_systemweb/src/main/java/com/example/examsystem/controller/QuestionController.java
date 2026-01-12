package com.example.examsystem.controller;

import com.example.examsystem.entity.Category;
import com.example.examsystem.entity.Question;
import com.example.examsystem.service.CategoryService;
import com.example.examsystem.service.QuestionService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@Controller
@RequestMapping("/admin/question")
public class QuestionController {

    @Resource
    private QuestionService questionService;

    @Resource
    private CategoryService categoryService;

    // 题目列表页面
    @GetMapping("/list")
    public String list(@RequestParam(value = "categoryId", required = false) Long categoryId,
                      @RequestParam(value = "difficulty", required = false) Integer difficulty,
                      @RequestParam(value = "type", required = false) Integer type,
                      @RequestParam(value = "page", defaultValue = "1") Integer page,
                      @RequestParam(value = "pageSize", defaultValue = "10") Integer pageSize,
                      Model model) {
        // 使用MyBatis-Plus的分页查询
        com.baomidou.mybatisplus.extension.plugins.pagination.Page<Question> questionPage = new com.baomidou.mybatisplus.extension.plugins.pagination.Page<>(page, pageSize);
        com.baomidou.mybatisplus.core.metadata.IPage<Question> resultPage = questionService.getQuestionsPage(questionPage, categoryId, difficulty, type);
        
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("questions", resultPage.getRecords());
        model.addAttribute("categories", categories);
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("difficulty", difficulty);
        model.addAttribute("type", type);
        
        // 添加分页信息
        model.addAttribute("page", resultPage.getCurrent());
        model.addAttribute("pageSize", resultPage.getSize());
        model.addAttribute("total", resultPage.getTotal());
        model.addAttribute("pages", resultPage.getPages());
        
        return "admin/question/list";
    }

    // 添加题目页面
    @GetMapping("/add")
    public String add(Model model) {
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("categories", categories);
        return "admin/question/add";
    }

    // 添加题目提交
    @PostMapping("/add")
    public String add(Question question) {
        questionService.addQuestion(question);
        return "redirect:/admin/question/list";
    }

    // 编辑题目页面
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model) {
        Question question = questionService.getById(id);
        List<Category> categories = categoryService.getAllCategories();
        model.addAttribute("question", question);
        model.addAttribute("categories", categories);
        return "admin/question/edit";
    }

    // 编辑题目提交
    @PostMapping("/edit")
    public String edit(Question question) {
        questionService.updateQuestion(question);
        return "redirect:/admin/question/list";
    }

    // 删除题目
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id) {
        questionService.deleteQuestion(id);
        return "redirect:/admin/question/list";
    }

    // 批量删除题目
    @PostMapping("/batchDelete")
    public String batchDelete(@RequestParam("ids") List<Long> ids) {
        questionService.batchDeleteQuestions(ids);
        return "redirect:/admin/question/list";
    }
}
