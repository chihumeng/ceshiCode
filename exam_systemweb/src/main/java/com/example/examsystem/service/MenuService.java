package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.Menu;

import java.util.List;

public interface MenuService extends IService<Menu> {
    /**
     * 根据用户角色获取菜单列表
     * @param role 用户角色
     * @return 菜单列表
     */
    List<Menu> getMenusByRole(String role);

    /**
     * 获取菜单树结构
     * @param menus 菜单列表
     * @return 菜单树
     */
    List<Menu> buildMenuTree(List<Menu> menus);

    /**
     * 获取所有顶级菜单
     * @return 顶级菜单列表
     */
    List<Menu> getTopMenus();

    /**
     * 根据父菜单ID获取子菜单
     * @param parentId 父菜单ID
     * @return 子菜单列表
     */
    List<Menu> getMenusByParentId(Long parentId);
}
