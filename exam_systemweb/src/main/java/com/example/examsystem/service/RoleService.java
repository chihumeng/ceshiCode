package com.example.examsystem.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.examsystem.entity.Role;

import java.util.List;

public interface RoleService extends IService<Role> {
    /**
     * 获取所有角色列表
     * @return 角色列表
     */
    List<Role> getAllRoles();

    /**
     * 根据角色ID获取角色
     * @param id 角色ID
     * @return 角色
     */
    Role getRoleById(Long id);

    /**
     * 保存角色
     * @param role 角色信息
     * @return 是否保存成功
     */
    boolean saveRole(Role role);

    /**
     * 更新角色
     * @param role 角色信息
     * @return 是否更新成功
     */
    boolean updateRole(Role role);

    /**
     * 删除角色
     * @param id 角色ID
     * @return 是否删除成功
     */
    boolean deleteRole(Long id);
}