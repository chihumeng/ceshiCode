package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.Category;

import java.util.List;

public interface CategoryService extends IService<Category> {
    /**
     * 获取所有分类列表
     * @return 分类列表
     */
    List<Category> getAllCategories();

    /**
     * 根据父分类ID获取子分类
     * @param parentId 父分类ID
     * @return 子分类列表
     */
    List<Category> getCategoriesByParentId(Long parentId);

    /**
     * 添加分类
     * @param category 分类信息
     * @return 添加结果
     */
    boolean addCategory(Category category);

    /**
     * 更新分类
     * @param category 分类信息
     * @return 更新结果
     */
    boolean updateCategory(Category category);

    /**
     * 删除分类
     * @param id 分类ID
     * @return 删除结果
     */
    boolean deleteCategory(Long id);
}
