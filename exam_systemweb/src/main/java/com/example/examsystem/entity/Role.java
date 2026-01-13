package com.example.examsystem.entity;

import lombok.Data;
import java.util.Date;

@Data
public class Role {
    private Long id;
    private String name;
    private String code;
    private String description;
    private Integer status;
    private Date createTime;
    private Date updateTime;
}