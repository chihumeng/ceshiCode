# 考试系统 (Exam System)

基于Spring Boot和MyBatis-Plus构建的在线考试系统，支持管理员、教师和学生角色的完整功能。

## 项目特性

- 基于Spring Boot 2.7.18构建
- 使用MyBatis-Plus进行数据库操作
- 集成Spring Security实现RBAC权限管理
- 前端使用JSP和Bootstrap构建
- 支持自动代码生成功能

## 技术栈

- **后端框架**: Spring Boot 2.7.18
- **ORM框架**: MyBatis-Plus 3.5.3.1
- **数据库**: MySQL 8.0
- **前端技术**: JSP, Bootstrap 5
- **安全框架**: Spring Security
- **构建工具**: Maven

## 项目结构

```
├── src/main/java/com/example/examsystem/
│   ├── config/         # 配置类
│   ├── controller/     # 控制器
│   ├── entity/         # 实体类
│   ├── mapper/         # Mapper接口
│   ├── service/        # 服务层
│   └── ExamSystemApplication.java  # 应用入口
├── src/main/resources/  # 配置文件
└── src/main/webapp/     # JSP页面
```

## 代码生成器使用说明

### 功能介绍

项目集成了MyBatis-Plus代码生成器，可以快速生成实体类、Mapper接口、Service和Controller等代码。

### 使用方法

1. **修改配置**

   在`com.example.examsystem.config.CodeGenerator`类中修改以下配置：

   ```java
   // 数据库连接配置
   String url = "jdbc:mysql://localhost:3306/exam_system?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai";
   String username = "root";
   String password = "200314";
   
   // 要生成的表名
   .addInclude("your_table_name")
   ```

2. **运行生成器**

   直接运行`CodeGenerator`类的`main`方法即可生成代码。

3. **自定义生成策略**

   可以通过修改`strategyConfig`来调整代码生成策略，如：
   - 实体类命名策略
   - 是否启用Lombok
   - 是否启用Swagger注解
   - 控制器风格等

### 生成的文件结构

```
├── entity/       # 实体类（带Lombok注解）
├── mapper/       # Mapper接口
├── service/      # Service接口
├── service/impl/ # Service实现类
└── controller/   # Controller类
```

## 启动项目

1. **配置数据库**

   在`src/main/resources/application.yml`中配置数据库连接信息。

2. **运行项目**

   使用Maven命令启动：
   ```bash
   mvn spring-boot:run
   ```

3. **访问项目**

   项目默认端口为8081，访问地址：
   ```
   http://localhost:8081/exam_system
   ```

## 主要功能模块

- **管理员模块**：用户管理、角色管理、权限管理、菜单管理
- **教师模块**：试卷管理、题目管理、考试管理
- **学生模块**：在线考试、成绩查询、个人中心

## 许可证

MIT License