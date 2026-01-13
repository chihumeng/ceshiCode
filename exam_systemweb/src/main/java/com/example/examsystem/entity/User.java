package com.example.examsystem.entity;

import lombok.Data;
import java.util.Date;

@Data
public class User {
    private Long id;
    private String username;
    private String password;
    private String realName;
    private String email;
    private String phone;
    private String role;
    private Integer status;
    private Date createTime;
    private Date updateTime;
    private Date lastLoginTime;
}