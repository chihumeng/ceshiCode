package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.User;
import com.example.examsystem.mapper.UserMapper;
import com.example.examsystem.service.UserService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Date;

@Service
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {

    @Resource
    private PasswordEncoder passwordEncoder;

    @Override
    public boolean register(User user) {
        // 检查用户名是否已存在
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("username", user.getUsername());
        if (baseMapper.selectCount(queryWrapper) > 0) {
            return false;
        }

        // 检查邮箱是否已存在
        queryWrapper.clear();
        queryWrapper.eq("email", user.getEmail());
        if (baseMapper.selectCount(queryWrapper) > 0) {
            return false;
        }

        // 加密密码
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        // 设置默认角色为学生
        if (user.getRole() == null) {
            user.setRole("student");
        } else {
            // 确保数据库中存储的角色没有ROLE_前缀
            if (user.getRole().startsWith("ROLE_")) {
                user.setRole(user.getRole().substring(5));
            }
        }
        // 设置默认状态为启用
        user.setStatus(1);
        // 设置创建时间和更新时间
        Date now = new Date();
        user.setCreateTime(now);
        user.setUpdateTime(now);

        // 插入用户
        return save(user);
    }

    @Override
    public User findByUsername(String username) {
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("username", username);
        return baseMapper.selectOne(queryWrapper);
    }

    @Override
    public boolean updateUser(User user) {
        // 更新用户信息，不更新密码
        user.setPassword(null);
        user.setUpdateTime(new Date());
        return updateById(user);
    }

    @Override
    public boolean resetPassword(Long userId, String newPassword) {
        User user = new User();
        user.setId(userId);
        user.setPassword(passwordEncoder.encode(newPassword));
        user.setUpdateTime(new Date());
        return updateById(user);
    }

    @Override
    public boolean updatePassword(Long userId, String oldPassword, String newPassword) {
        // 获取用户信息
        User user = getById(userId);
        if (user == null) {
            return false;
        }
        
        // 验证旧密码是否正确
        if (!passwordEncoder.matches(oldPassword, user.getPassword())) {
            return false;
        }
        
        // 更新密码
        user.setPassword(passwordEncoder.encode(newPassword));
        user.setUpdateTime(new Date());
        return updateById(user);
    }
}
