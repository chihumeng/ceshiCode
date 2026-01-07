package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.Category;
import com.example.examsystem.mapper.CategoryMapper;
import com.example.examsystem.service.CategoryService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CategoryServiceImpl extends ServiceImpl<CategoryMapper, Category> implements CategoryService {

    @Override
    public List<Category> getAllCategories() {
        QueryWrapper<Category> queryWrapper = new QueryWrapper<>();
        queryWrapper.orderByAsc("level", "sort");
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public List<Category> getCategoriesByParentId(Long parentId) {
        QueryWrapper<Category> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("parent_id", parentId);
        queryWrapper.orderByAsc("sort");
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public boolean addCategory(Category category) {
        // 设置分类级别
        if (category.getParentId() == 0) {
            category.setLevel(1);
        } else {
            Category parentCategory = baseMapper.selectById(category.getParentId());
            category.setLevel(parentCategory.getLevel() + 1);
        }
        return save(category);
    }

    @Override
    public boolean updateCategory(Category category) {
        // 更新分类时，不能修改父分类ID，因为会影响分类级别
        category.setParentId(null);
        return updateById(category);
    }

    @Override
    public boolean deleteCategory(Long id) {
        // 检查是否有子分类
        QueryWrapper<Category> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("parent_id", id);
        long count = baseMapper.selectCount(queryWrapper);
        if (count > 0) {
            return false; // 有子分类，不能删除
        }
        return removeById(id);
    }
}
