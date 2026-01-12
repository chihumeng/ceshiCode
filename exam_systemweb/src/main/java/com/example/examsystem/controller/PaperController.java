package com.example.examsystem.controller;

import com.example.examsystem.entity.Paper;
import com.example.examsystem.entity.PaperQuestion;
import com.example.examsystem.service.PaperService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.annotation.ModelAttribute;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import com.example.examsystem.service.QuestionService;

@Controller
@RequestMapping("/admin/paper")
public class PaperController {

    @Resource
    private PaperService paperService;
    
    @Resource
    private QuestionService questionService;

    // 试卷列表页面
    @GetMapping("/list")
    public String list(Model model) {
        List<Paper> papers = paperService.getAllPapers();
        model.addAttribute("papers", papers);
        return "admin/paper/list";
    }

    // 添加试卷页面
    @GetMapping("/add")
    public String add() {
        return "admin/paper/add";
    }

    // 编辑试卷页面
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model) {
        Paper paper = paperService.getPaperWithQuestions(id);
        List<PaperQuestion> paperQuestions = paperService.getPaperQuestions(id);
        model.addAttribute("paper", paper);
        model.addAttribute("paperQuestions", paperQuestions);
        return "admin/paper/edit";
    }

    // 删除试卷
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id) {
        paperService.deletePaper(id);
        return "redirect:/admin/paper/list";
    }

    // 处理添加试卷
    @PostMapping("/add")
    public String addPaper(@ModelAttribute Paper paper) {
        paperService.addPaper(paper);
        return "redirect:/admin/paper/list";
    }

    // 处理编辑试卷
    @PostMapping("/edit")
    public String editPaper(@ModelAttribute Paper paper) {
        paperService.updatePaper(paper);
        return "redirect:/admin/paper/list";
    }
    
    // 随机组卷页面
    @GetMapping("/autoGenerate")
    public String autoGenerate() {
        return "admin/paper/autoGenerate";
    }
    
    // 处理随机组卷
    @PostMapping("/autoGenerate")
    public String handleAutoGenerate(@ModelAttribute Paper paper, @RequestParam Map<String, Object> params) {
        paperService.autoGeneratePaper(paper, params);
        return "redirect:/admin/paper/list";
    }
}
