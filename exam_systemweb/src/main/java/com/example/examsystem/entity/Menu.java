package com.example.examsystem.entity;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.extension.activerecord.Model;
import lombok.Data;
import lombok.experimental.Accessors;

import java.io.Serializable;
import java.util.Date;

@Data
@Accessors(chain = true)
@TableName("menu")
public class Menu extends Model<Menu> {
    @TableId
    private Long id;
    private String name;
    private String path;
    private Long parentId;
    private Integer level;
    private Integer sort;
    private String icon;
    private String roles;
    private Integer status;
    private Date createTime;
    private Date updateTime;

    @Override
    public Serializable pkVal() {
        return this.id;
    }
}