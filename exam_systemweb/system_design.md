# 计算机等级考试在线题库系统设计与开发

## 1. 需求分析

### 1.1 系统功能需求

#### 1.1.1 用户管理模块
- 用户注册与登录
- 用户信息管理
- 权限控制（管理员、教师、学生）
- 密码重置

#### 1.1.2 题库管理模块
- 题目添加、修改、删除、查询
- 题目分类管理
- 题目难度设置
- 题目导入导出

#### 1.1.3 考试管理模块
- 试卷生成（手动组卷、自动组卷）
- 考试安排
- 考试监控
- 考试规则设置（时间、次数限制等）

#### 1.1.4 成绩管理模块
- 自动评分
- 成绩查询
- 成绩统计分析
- 成绩导出

#### 1.1.5 系统管理模块
- 系统参数设置
- 操作日志管理
- 数据备份与恢复

### 1.2 非功能需求
- 系统性能：支持1000+并发用户
- 系统可用性：99.9%
- 系统安全性：数据加密、权限控制、防止SQL注入
- 系统可扩展性：模块化设计，便于功能扩展

## 2. 技术选型

### 2.1 后端技术
- 框架：Spring Boot 2.7.x
- 数据库：MySQL 8.0
- ORM框架：MyBatis Plus
- 安全框架：Spring Security
- 构建工具：Maven
- API文档：Swagger
- 代码生成器：MyBatis Plus Generator

### 2.2 前端技术
- HTML/CSS/JavaScript
- Bootstrap 5
- jQuery
- Thymeleaf模板引擎

### 2.3 其他技术
- 缓存：Redis
- 文件存储：MinIO（可选）

## 3. 系统架构设计

### 3.1 分层架构
- **表现层（Controller）**：处理HTTP请求，返回响应
- **业务层（Service）**：实现业务逻辑
- **数据访问层（DAO/Mapper）**：与数据库交互
- **实体层（Entity）**：数据模型
- **工具层（Util）**：通用工具类

### 3.2 模块化设计
- `user-module`：用户管理
- `question-module`：题库管理
- `exam-module`：考试管理
- `score-module`：成绩管理
- `system-module`：系统管理

### 3.3 核心流程

#### 3.3.1 用户登录流程
1. 用户提交登录信息
2. 系统验证用户身份
3. 生成并返回Token
4. 用户使用Token访问受限资源

#### 3.3.2 考试流程
1. 用户选择考试
2. 系统生成试卷
3. 用户开始考试
4. 系统计时并监控考试
5. 用户提交答案
6. 系统自动评分
7. 显示考试结果

## 4. 数据库设计

### 4.1 用户表（user）
| 字段名 | 数据类型 | 长度 | 约束 | 描述 |
| --- | --- | --- | --- | --- |
| id | bigint | 20 | PRIMARY KEY, AUTO_INCREMENT | 用户ID |
| username | varchar | 50 | UNIQUE, NOT NULL | 用户名 |
| password | varchar | 100 | NOT NULL | 密码 |
| email | varchar | 100 | UNIQUE, NOT NULL | 邮箱 |
| role | varchar | 20 | NOT NULL | 角色（admin/teacher/student） |
| status | tinyint | 1 | NOT NULL DEFAULT 1 | 状态（1-启用，0-禁用） |
| create_time | datetime | - | NOT NULL | 创建时间 |
| update_time | datetime | - | NOT NULL | 更新时间 |

### 4.2 题目分类表（category）
| 字段名 | 数据类型 | 长度 | 约束 | 描述 |
| --- | --- | --- | --- | --- |
| id | bigint | 20 | PRIMARY KEY, AUTO_INCREMENT | 分类ID |
| name | varchar | 50 | NOT NULL | 分类名称 |
| parent_id | bigint | 20 | DEFAULT 0 | 父分类ID |
| level | tinyint | 1 | NOT NULL | 分类级别 |
| sort | int | 11 | NOT NULL | 排序 |
| status | tinyint | 1 | NOT NULL DEFAULT 1 | 状态 |

### 4.3 题目表（question）
| 字段名 | 数据类型 | 长度 | 约束 | 描述 |
| --- | --- | --- | --- | --- |
| id | bigint | 20 | PRIMARY KEY, AUTO_INCREMENT | 题目ID |
| content | text | - | NOT NULL | 题干 |
| option_a | varchar | 255 | NULL | 选项A |
| option_b | varchar | 255 | NULL | 选项B |
| option_c | varchar | 255 | NULL | 选项C |
| option_d | varchar | 255 | NULL | 选项D |
| answer | varchar | 10 | NOT NULL | 答案 |
| analysis | text | - | NULL | 解析 |
| difficulty | tinyint | 1 | NOT NULL | 难度（1-简单，2-中等，3-困难） |
| category_id | bigint | 20 | NOT NULL | 分类ID |
| type | tinyint | 1 | NOT NULL | 类型（1-选择题，2-判断题，3-填空题，4-简答题） |
| score | int | 11 | NOT NULL | 分值 |
| create_time | datetime | - | NOT NULL | 创建时间 |
| update_time | datetime | - | NOT NULL | 更新时间 |

### 4.4 试卷表（paper）
| 字段名 | 数据类型 | 长度 | 约束 | 描述 |
| --- | --- | --- | --- | --- |
| id | bigint | 20 | PRIMARY KEY, AUTO_INCREMENT | 试卷ID |
| name | varchar | 100 | NOT NULL | 试卷名称 |
| description | varchar | 255 | NULL | 试卷描述 |
| total_score | int | 11 | NOT NULL | 总分 |
| exam_time | int | 11 | NOT NULL | 考试时间（分钟） |
| create_by | bigint | 20 | NOT NULL | 创建人ID |
| create_time | datetime | - | NOT NULL | 创建时间 |
| update_time | datetime | - | NOT NULL | 更新时间 |

### 4.5 试卷题目关系表（paper_question）
| 字段名 | 数据类型 | 长度 | 约束 | 描述 |
| --- | --- | --- | --- | --- |
| id | bigint | 20 | PRIMARY KEY, AUTO_INCREMENT | 关系ID |
| paper_id | bigint | 20 | NOT NULL | 试卷ID |
| question_id | bigint | 20 | NOT NULL | 题目ID |
| score | int | 11 | NOT NULL | 本题分值 |
| sort | int | 11 | NOT NULL | 排序 |

### 4.6 考试记录表（exam_record）
| 字段名 | 数据类型 | 长度 | 约束 | 描述 |
| --- | --- | --- | --- | --- |
| id | bigint | 20 | PRIMARY KEY, AUTO_INCREMENT | 考试记录ID |
| user_id | bigint | 20 | NOT NULL | 用户ID |
| paper_id | bigint | 20 | NOT NULL | 试卷ID |
| start_time | datetime | - | NOT NULL | 开始时间 |
| end_time | datetime | - | NULL | 结束时间 |
| total_score | int | 11 | NULL | 总分 |
| status | tinyint | 1 | NOT NULL | 状态（1-进行中，2-已完成，3-已过期） |

### 4.7 答题记录表（answer_record）
| 字段名 | 数据类型 | 长度 | 约束 | 描述 |
| --- | --- | --- | --- | --- |
| id | bigint | 20 | PRIMARY KEY, AUTO_INCREMENT | 答题记录ID |
| exam_record_id | bigint | 20 | NOT NULL | 考试记录ID |
| question_id | bigint | 20 | NOT NULL | 题目ID |
| user_answer | varchar | 255 | NULL | 用户答案 |
| correct | tinyint | 1 | NOT NULL | 是否正确（1-正确，0-错误） |
| score | int | 11 | NOT NULL | 得分 |

## 5. 系统安全设计

### 5.1 身份认证
- 基于Spring Security的认证机制
- 密码加密存储（BCrypt）
- 验证码功能

### 5.2 授权控制
- 基于角色的访问控制（RBAC）
- 细粒度的权限管理

### 5.3 数据安全
- 输入验证与过滤
- SQL注入防护
- XSS攻击防护
- CSRF攻击防护

## 6. 系统部署设计

### 6.1 服务器配置
- 应用服务器：Tomcat 9
- 数据库服务器：MySQL 8.0
- 缓存服务器：Redis 6.0

### 6.2 部署架构
- 单服务器部署（开发环境）
- 集群部署（生产环境）
- 负载均衡

## 7. 系统测试计划

### 7.1 单元测试
- 对核心业务逻辑进行单元测试
- 测试覆盖率达到80%以上

### 7.2 集成测试
- 测试模块间的集成
- 测试接口的正确性

### 7.3 系统测试
- 功能测试
- 性能测试
- 安全测试
- 兼容性测试

### 7.4 用户验收测试
- 邀请用户进行测试
- 收集用户反馈
- 优化系统功能