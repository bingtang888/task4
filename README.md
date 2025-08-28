# 个人博客系统

一个使用 Go 语言、Gin 框架和 GORM 开发的现代化个人博客系统，支持用户认证、文章管理和完整的评论功能。

## 功能特性

- 🔐 **用户认证系统**：注册、登录、JWT 身份验证
- 📝 **文章管理**：创建、编辑、删除、查看文章
- 💬 **评论功能**：在文章列表页面直接查看和发表评论
- 📄 **独立我的文章页面**：专门的文章管理界面
- 🎨 **响应式前端**：现代化的 HTML/CSS/JS 界面
- 🔒 **权限控制**：只能编辑/删除自己的文章和评论
- 📱 **移动端适配**：支持各种屏幕尺寸
- ⚡ **实时交互**：评论数实时更新，字符计数器
- 🚀 **单页应用体验**：无需页面跳转的流畅操作

## 技术栈

### 后端
- **Go 1.21+**：编程语言
- **Gin**：Web 框架
- **GORM**：ORM 数据库操作
- **JWT**：身份认证
- **bcrypt**：密码加密
- **MySQL**：数据库
- **Logrus**：日志记录

### 前端
- **HTML5**：页面结构
- **CSS3**：样式设计，包含动画效果
- **JavaScript ES6+**：现代化交互逻辑
- **Font Awesome 6.0**：图标库

## 项目结构

```
personal-blog/
├── config/
│   └── database.go          # 数据库配置
├── controllers/
│   ├── auth.go             # 用户认证控制器
│   ├── posts.go            # 文章管理控制器
│   └── comments.go         # 评论管理控制器
├── middleware/
│   └── auth.go             # JWT 认证中间件
├── models/
│   └── models.go           # 数据模型定义
├── static/
│   ├── css/
│   │   └── style.css       # 响应式样式文件
│   └── js/
│       ├── app.js          # 首页前端逻辑
│       └── my-posts.js     # 我的文章页面逻辑
├── templates/
│   ├── index.html          # 主页模板
│   └── my-posts.html       # 我的文章页面模板
├── utils/
│   └── jwt.go              # JWT 工具函数
├── database.sql            # 数据库初始化脚本
├── go.mod                  # Go 模块文件
├── go.sum                  # Go 依赖校验文件
├── main.go                 # 主程序入口
├── test_api.http           # API 测试文件
├── test_login.http         # 登录测试文件
└── README.md               # 项目说明
```

## 环境要求

- Go 1.21 或更高版本
- MySQL 5.7 或更高版本
- 现代浏览器（支持 ES6+）

## 安装和运行

### 1. 克隆项目

```bash
git clone <repository-url>
cd personal-blog
```

### 2. 安装依赖

```bash
go mod tidy
```

### 3. 数据库设置

#### 创建数据库和用户
```sql
-- 连接到 MySQL
mysql -u root -p

-- 创建数据库
CREATE DATABASE personal_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 创建用户（如果需要）
CREATE USER 'blog_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON personal_blog.* TO 'blog_user'@'localhost';
FLUSH PRIVILEGES;
```

#### 导入数据库结构
```bash
mysql -u root -p1234 personal_blog < database.sql
```

### 4. 配置数据库连接

编辑 `config/database.go` 文件，根据你的数据库配置修改连接参数：

```go
config := DatabaseConfig{
    Host:     "localhost",
    Port:     "3306",
    Username: "root",        // 你的数据库用户名
    Password: "1234",        // 你的数据库密码
    Database: "personal_blog",
}
```

### 5. 运行应用

```bash
go run main.go
```

服务器将在 `http://localhost:8080` 启动。

## 核心功能详解

### 1. 评论系统
本系统的评论功能完全集成在文章列表页面中，无需跳转到详情页：

- **查看评论**：点击"查看评论"按钮直接在文章下方展开评论列表
- **发表评论**：点击"写评论"按钮显示评论表单（需要登录）
- **实时计数**：评论数量实时更新，支持500字符限制和字符计数器
- **权限控制**：只有评论作者可以删除自己的评论
- **响应式设计**：评论区域完全适配移动端

### 2. 我的文章页面
独立的文章管理页面（`/my-posts`），提供完整的文章管理功能：

- **文章列表**：显示当前用户的所有文章
- **创建文章**：内置文章创建表单
- **编辑文章**：直接编辑文章标题和内容
- **删除文章**：安全删除确认机制
- **评论管理**：在文章管理页面也可以查看和管理评论
- **分页支持**：支持大量文章的分页浏览

### 3. 用户体验优化
- **无刷新操作**：所有操作都通过AJAX实现，无需页面刷新
- **加载状态**：操作过程中显示加载动画
- **消息提示**：操作结果实时反馈给用户
- **表单验证**：前端和后端双重验证确保数据安全
- **缓存控制**：开发模式下禁用静态文件缓存便于调试

## API 接口文档

### 页面路由
```
GET /                    # 首页（文章列表）
GET /my-posts           # 我的文章页面
```

### 认证相关 API

#### 用户注册
```http
POST /api/v1/auth/register
Content-Type: application/json

{
    "username": "testuser",     # 3-20字符，唯一
    "email": "test@example.com", # 邮箱格式，唯一
    "password": "123456"         # 最少6字符
}
```

#### 用户登录
```http
POST /api/v1/auth/login
Content-Type: application/json

{
    "username": "testuser",
    "password": "123456"
}

# 响应
{
    "message": "登录成功",
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
        "id": 1,
        "username": "testuser",
        "email": "test@example.com"
    }
}
```

#### 获取用户信息
```http
GET /api/v1/auth/profile
Authorization: Bearer <token>
```

### 文章相关 API

#### 获取文章列表（首页）
```http
GET /api/v1/posts?page=1&limit=10

# 响应包含分页信息
{
    "posts": [...],
    "pagination": {
        "page": 1,
        "limit": 10,
        "total": 25,
        "total_pages": 3
    }
}
```

#### 获取我的文章
```http
GET /api/v1/my-posts?page=1&limit=10
Authorization: Bearer <token>
```

#### 获取单个文章
```http
GET /api/v1/posts/{id}
```

#### 创建文章
```http
POST /api/v1/posts
Authorization: Bearer <token>
Content-Type: application/json

{
    "title": "文章标题",      # 1-200字符
    "content": "文章内容"     # 必填
}
```

#### 更新文章
```http
PUT /api/v1/posts/{id}
Authorization: Bearer <token>
Content-Type: application/json

{
    "title": "更新的标题",
    "content": "更新的内容"
}
```

#### 删除文章
```http
DELETE /api/v1/posts/{id}
Authorization: Bearer <token>
```

### 评论相关 API

#### 创建评论
```http
POST /api/v1/comments
Authorization: Bearer <token>
Content-Type: application/json

{
    "content": "评论内容",    # 1-500字符
    "post_id": 1
}
```

#### 获取文章评论
```http
GET /api/v1/comments/post/{post_id}?page=1&limit=20

# 响应
{
    "comments": [
        {
            "id": 1,
            "content": "评论内容",
            "created_at": "2024-01-01T12:00:00Z",
            "user": {
                "id": 2,
                "username": "commenter"
            }
        }
    ],
    "pagination": {...}
}
```

#### 删除评论
```http
DELETE /api/v1/comments/{id}
Authorization: Bearer <token>
```

#### 获取我的评论
```http
GET /api/v1/my-comments
Authorization: Bearer <token>
```

## 使用说明

### 1. 首次访问
打开浏览器访问 `http://localhost:8080`，您将看到：
- 所有用户发布的文章列表
- 每篇文章下方的评论按钮
- 顶部导航栏的登录/注册选项

### 2. 用户注册
1. 点击导航栏的"注册"按钮
2. 填写用户名（3-20字符）、有效邮箱和密码（最少6字符）
3. 提交注册表单
4. 注册成功后会自动跳转到登录页面

### 3. 用户登录
1. 点击导航栏的"登录"按钮
2. 输入用户名和密码
3. 登录成功后导航栏会显示："我的文章"、"写文章"、"退出"选项

### 4. 浏览和评论文章
**在首页文章列表中：**
- 点击"查看评论"按钮展开/收起评论列表
- 点击"写评论"按钮显示评论表单（需要登录）
- 评论支持最多500字符，带有实时字符计数
- 只有评论作者可以删除自己的评论

### 5. 创建文章
**方式一：在首页**
- 登录后点击导航栏的"写文章"
- 填写文章标题（最多200字符）和内容
- 点击"发布文章"

**方式二：在我的文章页面**
- 访问 `/my-posts` 或点击"我的文章"
- 点击"写文章"按钮
- 填写并发布文章

### 6. 管理文章
**在我的文章页面（`/my-posts`）：**
- 查看所有自己发布的文章
- 点击"编辑"按钮修改文章标题和内容
- 点击"删除"按钮删除文章（需要确认）
- 同样支持查看和管理文章下的评论
- 支持分页浏览大量文章

### 7. 评论管理
- 在任何页面的文章下方都可以查看评论
- 评论作者可以删除自己的评论
- 评论数量会实时更新显示
- 支持多行文本和换行显示

## 测试用例

### 使用 Postman 测试

#### 1. 用户注册测试
```
POST http://localhost:8080/api/v1/auth/register
Content-Type: application/json

{
    "username": "testuser2",
    "email": "test2@example.com",
    "password": "123456"
}
```

#### 2. 用户登录测试
```
POST http://localhost:8080/api/v1/auth/login
Content-Type: application/json

{
    "username": "testuser2",
    "password": "123456"
}
```

#### 3. 创建文章测试
```
POST http://localhost:8080/api/v1/posts
Authorization: Bearer <从登录接口获取的token>
Content-Type: application/json

{
    "title": "测试文章标题",
    "content": "这是一篇测试文章的内容。"
}
```

#### 4. 获取文章列表测试
```
GET http://localhost:8080/api/v1/posts?page=1&limit=5
```

## 开发说明

### 添加新功能
1. 在 `models/models.go` 中定义数据模型
2. 在相应的 `controllers/` 文件中实现业务逻辑
3. 在 `main.go` 中添加路由
4. 更新前端界面和 JavaScript 代码

### 数据库迁移
GORM 会自动处理数据库迁移，当你修改模型结构时，重启应用即可自动更新数据库表结构。

### 安全注意事项
- 生产环境中请修改 JWT 密钥（`utils/jwt.go` 中的 `jwtSecret`）
- 使用 HTTPS 协议
- 定期更新依赖包
- 实施适当的访问控制和输入验证

## 故障排除

### 常见问题

1. **数据库连接失败**
   - 检查 MySQL 服务是否启动
   - 验证数据库连接参数是否正确
   - 确认数据库用户权限

2. **端口被占用**
   - 修改 `main.go` 中的端口号
   - 或者停止占用 8080 端口的其他服务

3. **前端页面无法加载**
   - 检查静态文件路径是否正确
   - 确认模板文件是否存在

## 贡献指南

1. Fork 项目
2. 创建功能分支
3. 提交更改
4. 推送到分支
5. 创建 Pull Request

## 许可证

MIT License

## 联系方式

如有问题或建议，请通过以下方式联系：
- 提交 Issue
- 发送邮件

---

**享受你的博客写作之旅！** 🚀
