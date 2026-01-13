package com.example.examsystem.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.examsystem.entity.Paper;
import com.example.examsystem.mapper.PaperMapper;
import com.example.examsystem.service.PaperService;
import org.springframework.stereotype.Service;

/**
 * 试卷服务实现类
 */
@Service
public class PaperServiceImpl extends ServiceImpl<PaperMapper, Paper> implements PaperService {
}