package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.Menu;
import com.example.examsystem.mapper.MenuMapper;
import com.example.examsystem.service.MenuService;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class MenuServiceImpl extends ServiceImpl<MenuMapper, Menu> implements MenuService {

    @Override
    public List<Menu> getMenusByRole(String role) {
        // 查询启用的菜单
        QueryWrapper<Menu> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("status", 1)
                .orderByAsc("sort");

        // 根据角色过滤菜单
        List<Menu> allMenus = baseMapper.selectList(queryWrapper);
        
        // 处理角色格式，确保能匹配带ROLE_前缀的菜单角色
        String roleToCheck;
        if (role.startsWith("ROLE_")) {
            roleToCheck = role;
        } else {
            roleToCheck = "ROLE_" + role.toUpperCase();
        }
        
        return allMenus.stream()
                .filter(menu -> menu.getRoles() != null && menu.getRoles().contains(roleToCheck))
                .map(menu -> {
                    // 为管理员和教师角色的菜单路径添加/admin前缀
                    if (roleToCheck.equals("ROLE_ADMIN") || roleToCheck.equals("ROLE_TEACHER")) {
                        // 只修改分类管理、题目管理、试卷管理和用户管理的路径
                        if (menu.getName().equals("分类管理") || menu.getName().equals("题目管理") || 
                            menu.getName().equals("试卷管理") || menu.getName().equals("用户管理")) {
                            if (!menu.getPath().startsWith("/admin")) {
                                menu.setPath("/admin" + menu.getPath());
                            }
                        }
                    }
                    return menu;
                })
                .collect(Collectors.toList());
    }

    @Override
    public List<Menu> buildMenuTree(List<Menu> menus) {
        List<Menu> menuTree = new ArrayList<>();

        // 找出所有顶级菜单（parent_id为0）
        List<Menu> topMenus = menus.stream()
                .filter(menu -> menu.getParentId() == 0)
                .collect(Collectors.toList());

        // 为每个顶级菜单递归查找子菜单
        for (Menu topMenu : topMenus) {
            buildChildren(topMenu, menus);
            menuTree.add(topMenu);
        }

        return menuTree;
    }

    @Override
    public List<Menu> getTopMenus() {
        QueryWrapper<Menu> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("parent_id", 0)
                .orderByAsc("sort");
        return baseMapper.selectList(queryWrapper);
    }

    @Override
    public List<Menu> getMenusByParentId(Long parentId) {
        QueryWrapper<Menu> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("parent_id", parentId)
                .orderByAsc("sort");
        return baseMapper.selectList(queryWrapper);
    }

    /**
     * 递归构建子菜单
     * @param parentMenu 父菜单
     * @param allMenus 所有菜单
     */
    private void buildChildren(Menu parentMenu, List<Menu> allMenus) {
        List<Menu> children = allMenus.stream()
                .filter(menu -> menu.getParentId().equals(parentMenu.getId()))
                .collect(Collectors.toList());

        if (!children.isEmpty()) {
            parentMenu.setChildren(children);
            for (Menu child : children) {
                buildChildren(child, allMenus);
            }
        }
    }
}
