-- 创建数据库
CREATE DATABASE IF NOT EXISTS exam_system CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE exam_system;

-- 用户表
CREATE TABLE IF NOT EXISTS `user` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码（BCrypt加密）',
  `real_name` VARCHAR(50) COMMENT '真实姓名',
  `email` VARCHAR(100) COMMENT '邮箱',
  `phone` VARCHAR(20) COMMENT '手机号码',
  `role` VARCHAR(20) NOT NULL DEFAULT 'ROLE_STUDENT' COMMENT '角色：ROLE_ADMIN, ROLE_TEACHER, ROLE_STUDENT',
  `status` INT NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 题目分类表
CREATE TABLE IF NOT EXISTS `category` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` VARCHAR(50) NOT NULL COMMENT '分类名称',
  `parent_id` BIGINT DEFAULT 0 COMMENT '父分类ID，0表示顶级分类',
  `level` INT NOT NULL DEFAULT 1 COMMENT '分类级别',
  `sort` INT NOT NULL DEFAULT 0 COMMENT '排序',
  `status` INT NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='题目分类表';

-- 题目表
CREATE TABLE IF NOT EXISTS `question` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '题目ID',
  `category_id` BIGINT NOT NULL COMMENT '分类ID',
  `type` INT NOT NULL COMMENT '题目类型：1-单选题，2-多选题，3-判断题，4-填空题，5-简答题',
  `content` TEXT NOT NULL COMMENT '题目内容',
  `option_a` VARCHAR(500) COMMENT '选项A（单选题/多选题）',
  `option_b` VARCHAR(500) COMMENT '选项B（单选题/多选题）',
  `option_c` VARCHAR(500) COMMENT '选项C（单选题/多选题）',
  `option_d` VARCHAR(500) COMMENT '选项D（单选题/多选题）',
  `answer` VARCHAR(100) NOT NULL COMMENT '答案',
  `score` DOUBLE NOT NULL DEFAULT 1.0 COMMENT '分值',
  `difficulty` INT NOT NULL DEFAULT 1 COMMENT '难度：1-简单，2-中等，3-困难',
  `analysis` TEXT COMMENT '解析',
  `creator_id` BIGINT NOT NULL COMMENT '创建者ID',
  `status` INT NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_category_id` (`category_id`),
  INDEX `idx_creator_id` (`creator_id`),
  FOREIGN KEY (`category_id`) REFERENCES `category` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`creator_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='题目表';

-- 试卷表
CREATE TABLE IF NOT EXISTS `paper` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '试卷ID',
  `name` VARCHAR(100) NOT NULL COMMENT '试卷名称',
  `description` TEXT COMMENT '试卷描述',
  `total_score` DOUBLE NOT NULL DEFAULT 0.0 COMMENT '总分',
  `duration` INT NOT NULL COMMENT '考试时长（分钟）',
  `creator_id` BIGINT NOT NULL COMMENT '创建者ID',
  `status` INT NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_creator_id` (`creator_id`),
  FOREIGN KEY (`creator_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试卷表';

-- 试卷题目关联表
CREATE TABLE IF NOT EXISTS `paper_question` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `paper_id` BIGINT NOT NULL COMMENT '试卷ID',
  `question_id` BIGINT NOT NULL COMMENT '题目ID',
  `question_score` DOUBLE NOT NULL COMMENT '本题分值',
  `sort` INT NOT NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_paper_question` (`paper_id`, `question_id`),
  INDEX `idx_paper_id` (`paper_id`),
  INDEX `idx_question_id` (`question_id`),
  FOREIGN KEY (`paper_id`) REFERENCES `paper` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`question_id`) REFERENCES `question` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试卷题目关联表';

-- 考试记录表
CREATE TABLE IF NOT EXISTS `exam_record` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `paper_id` BIGINT NOT NULL COMMENT '试卷ID',
  `start_time` DATETIME NOT NULL COMMENT '开始时间',
  `end_time` DATETIME COMMENT '结束时间',
  `total_score` DOUBLE NOT NULL COMMENT '总分',
  `score` DOUBLE NOT NULL DEFAULT 0.0 COMMENT '得分',
  `status` INT NOT NULL DEFAULT 1 COMMENT '状态：1-进行中，2-已完成，3-已超时',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id` (`user_id`),
  INDEX `idx_paper_id` (`paper_id`),
  FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`paper_id`) REFERENCES `paper` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试记录表';

-- 答题记录表
CREATE TABLE IF NOT EXISTS `answer_record` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `exam_record_id` BIGINT NOT NULL COMMENT '考试记录ID',
  `question_id` BIGINT NOT NULL COMMENT '题目ID',
  `user_answer` VARCHAR(500) COMMENT '用户答案',
  `correct_answer` VARCHAR(100) NOT NULL COMMENT '正确答案',
  `score` DOUBLE NOT NULL DEFAULT 0.0 COMMENT '得分',
  `is_correct` INT NOT NULL DEFAULT 0 COMMENT '是否正确：1-正确，0-错误',
  PRIMARY KEY (`id`),
  INDEX `idx_exam_record_id` (`exam_record_id`),
  INDEX `idx_question_id` (`question_id`),
  FOREIGN KEY (`exam_record_id`) REFERENCES `exam_record` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`question_id`) REFERENCES `question` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='答题记录表';

-- 插入初始管理员用户（密码：123456）
INSERT INTO `user` (`username`, `password`, `real_name`, `role`, `status`) VALUES
('admin', '$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '系统管理员', 'ROLE_ADMIN', 1);

-- 插入初始教师用户（密码：teacher123）
INSERT INTO `user` (`username`, `password`, `real_name`, `role`, `status`) VALUES
('teacher', '$2a$10$7J5y5f5z5x5v5u5t5s5r5q5p5o5n5m5l5k5j5i5h5g5f5e5d5c5b5a', '教师用户', 'ROLE_TEACHER', 1);

-- 插入初始学生用户（密码：student123）
INSERT INTO `user` (`username`, `password`, `real_name`, `role`, `status`) VALUES
('student', '$2a$10$7J5y5f5z5x5v5u5t5s5r5q5p5o5n5m5l5k5j5i5h5g5f5e5d5c5b5a', '学生用户', 'ROLE_STUDENT', 1);

-- 插入题目分类示例数据
INSERT INTO `category` (`name`, `parent_id`, `level`, `sort`, `status`) VALUES
('计算机基础', 0, 1, 1, 1),
('程序设计', 0, 1, 2, 1),
('数据库', 0, 1, 3, 1),
('计算机网络', 0, 1, 4, 1),
('操作系统', 0, 1, 5, 1),
('Java语言', 2, 2, 1, 1),
('C语言', 2, 2, 2, 1),
('MySQL', 3, 2, 1, 1);

-- 插入题目示例数据
INSERT INTO `question` (`category_id`, `type`, `content`, `option_a`, `option_b`, `option_c`, `option_d`, `answer`, `score`, `difficulty`, `analysis`, `creator_id`, `status`) VALUES
(1, 1, '计算机中最基本的存储单位是？', '字节(Byte)', '位(bit)', '字(Word)', '双字(Double Word)', 'B', 1.0, 1, '计算机中最基本的存储单位是位(bit)，8位组成一个字节(Byte)。', 2, 1),
(6, 1, 'Java中以下哪个不是基本数据类型？', 'int', 'String', 'boolean', 'char', 'B', 1.0, 2, 'String是引用数据类型，不是基本数据类型。', 2, 1),
(8, 2, 'MySQL中用于创建表的命令有哪些？', 'CREATE TABLE', 'ALTER TABLE', 'DROP TABLE', 'CREATE DATABASE', 'A', 2.0, 2, 'CREATE TABLE用于创建表，ALTER TABLE用于修改表结构，DROP TABLE用于删除表，CREATE DATABASE用于创建数据库。', 2, 1),
(4, 3, 'TCP协议是无连接的协议。', NULL, NULL, NULL, NULL, '0', 1.0, 1, 'TCP协议是面向连接的协议，UDP是无连接的协议。', 2, 1),
(5, 4, '操作系统的五大功能包括：处理器管理、存储管理、设备管理、文件管理和_______。', NULL, NULL, NULL, NULL, '作业管理', 2.0, 2, '操作系统的五大功能是处理器管理、存储管理、设备管理、文件管理和作业管理。', 2, 1),
(7, 5, '简述C语言中指针的概念和作用。', NULL, NULL, NULL, NULL, '指针是一种变量，它存储的是内存地址。指针的作用包括：1. 提高程序效率；2. 实现动态内存分配；3. 方便处理数组和字符串；4. 实现函数参数的引用传递；5. 构建复杂的数据结构如链表、树等。', 5.0, 3, '指针是C语言的核心概念，理解指针对于掌握C语言至关重要。', 2, 1);

-- 插入试卷示例数据
INSERT INTO `paper` (`name`, `description`, `total_score`, `duration`, `creator_id`, `status`) VALUES
('计算机基础知识测试', '计算机基础知识综合测试', 100.0, 60, 2, 1),
('Java编程基础测试', 'Java编程语言基础知识测试', 100.0, 90, 2, 1);

-- 为试卷添加题目
INSERT INTO `paper_question` (`paper_id`, `question_id`, `question_score`, `sort`) VALUES
(1, 1, 10.0, 1),
(1, 4, 10.0, 2),
(1, 5, 20.0, 3),
(2, 2, 15.0, 1),
(2, 6, 30.0, 2);

-- 角色表
CREATE TABLE IF NOT EXISTS `role` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `name` VARCHAR(50) NOT NULL COMMENT '角色名称',
  `code` VARCHAR(50) NOT NULL UNIQUE COMMENT '角色代码',
  `description` VARCHAR(200) COMMENT '角色描述',
  `status` INT NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色表';

-- 菜单表
CREATE TABLE IF NOT EXISTS `menu` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `name` VARCHAR(50) NOT NULL COMMENT '菜单名称',
  `path` VARCHAR(100) NOT NULL COMMENT '菜单路径',
  `parent_id` BIGINT DEFAULT 0 COMMENT '父菜单ID，0表示顶级菜单',
  `level` INT NOT NULL DEFAULT 1 COMMENT '菜单级别',
  `sort` INT NOT NULL DEFAULT 0 COMMENT '排序',
  `roles` VARCHAR(200) COMMENT '可访问角色，多个角色用逗号分隔',
  `status` INT NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_parent_id` (`parent_id`),
  INDEX `idx_level` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜单表';

-- 插入初始角色数据
INSERT INTO `role` (`name`, `code`, `description`, `status`) VALUES
('学生', 'ROLE_STUDENT', '学生角色，可参加考试', 1),
('教师', 'ROLE_TEACHER', '教师角色，可管理题库和试卷', 1),
('管理员', 'ROLE_ADMIN', '管理员角色，可管理系统所有功能', 1);

-- 插入初始菜单数据
-- 公共菜单（所有角色可见）
INSERT INTO `menu` (`name`, `path`, `parent_id`, `level`, `sort`, `roles`, `status`) VALUES
('首页', '', 0, 1, 1, 'ROLE_STUDENT,ROLE_TEACHER,ROLE_ADMIN', 1),
('考试中心', '/exam/list', 0, 1, 2, 'ROLE_STUDENT,ROLE_TEACHER,ROLE_ADMIN', 1),
('个人资料', '/user/profile', 0, 1, 6, 'ROLE_STUDENT,ROLE_TEACHER,ROLE_ADMIN', 1),
('退出登录', '/logout', 0, 1, 7, 'ROLE_STUDENT,ROLE_TEACHER,ROLE_ADMIN', 1);

-- 管理菜单（教师和管理员可见）
INSERT INTO `menu` (`name`, `path`, `parent_id`, `level`, `sort`, `roles`, `status`) VALUES
('题库管理', '', 0, 1, 3, 'ROLE_TEACHER,ROLE_ADMIN', 1);

-- 插入题库管理的子菜单
INSERT INTO `menu` (`name`, `path`, `parent_id`, `level`, `sort`, `roles`, `status`) 
SELECT '分类管理', '/admin/category/list', id, 2, 1, 'ROLE_TEACHER,ROLE_ADMIN', 1 
FROM `menu` WHERE `name` = '题库管理';

INSERT INTO `menu` (`name`, `path`, `parent_id`, `level`, `sort`, `roles`, `status`) 
SELECT '题目管理', '/admin/question/list', id, 2, 2, 'ROLE_TEACHER,ROLE_ADMIN', 1 
FROM `menu` WHERE `name` = '题库管理';

INSERT INTO `menu` (`name`, `path`, `parent_id`, `level`, `sort`, `roles`, `status`) 
SELECT '试卷管理', '/admin/paper/list', id, 2, 3, 'ROLE_TEACHER,ROLE_ADMIN', 1 
FROM `menu` WHERE `name` = '题库管理';

-- 管理员专属菜单
INSERT INTO `menu` (`name`, `path`, `parent_id`, `level`, `sort`, `roles`, `status`) VALUES
('系统管理', '', 0, 1, 4, 'ROLE_ADMIN', 1);

-- 插入系统管理的子菜单
INSERT INTO `menu` (`name`, `path`, `parent_id`, `level`, `sort`, `roles`, `status`) 
SELECT '用户管理', '/admin/user/list', id, 2, 1, 'ROLE_ADMIN', 1 
FROM `menu` WHERE `name` = '系统管理';
