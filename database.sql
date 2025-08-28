-- 个人博客系统数据库初始化脚本
-- 数据库名称: personal_blog
-- 用户: root
-- 密码: 1234

-- 创建数据库
CREATE DATABASE IF NOT EXISTS personal_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 使用数据库
USE personal_blog;

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    created_at DATETIME(3) NULL,
    updated_at DATETIME(3) NULL,
    deleted_at DATETIME(3) NULL,
    username VARCHAR(191) NOT NULL UNIQUE,
    password VARCHAR(191) NOT NULL,
    email VARCHAR(191) NOT NULL UNIQUE,
    PRIMARY KEY (id),
    INDEX idx_users_deleted_at (deleted_at),
    INDEX idx_users_username (username),
    INDEX idx_users_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建文章表
CREATE TABLE IF NOT EXISTS posts (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    created_at DATETIME(3) NULL,
    updated_at DATETIME(3) NULL,
    deleted_at DATETIME(3) NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    user_id BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    INDEX idx_posts_deleted_at (deleted_at),
    INDEX idx_posts_user_id (user_id),
    INDEX idx_posts_created_at (created_at),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建评论表
CREATE TABLE IF NOT EXISTS comments (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    created_at DATETIME(3) NULL,
    updated_at DATETIME(3) NULL,
    deleted_at DATETIME(3) NULL,
    content TEXT NOT NULL,
    user_id BIGINT UNSIGNED NOT NULL,
    post_id BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    INDEX idx_comments_deleted_at (deleted_at),
    INDEX idx_comments_user_id (user_id),
    INDEX idx_comments_post_id (post_id),
    INDEX idx_comments_created_at (created_at),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 插入示例数据（可选）
-- 注意：密码是 "123456" 的bcrypt哈希值
INSERT INTO users (username, password, email, created_at, updated_at) VALUES 
('admin', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@example.com', NOW(), NOW()),
('testuser', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'test@example.com', NOW(), NOW())
ON DUPLICATE KEY UPDATE username=username;

-- 插入示例文章
INSERT INTO posts (title, content, user_id, created_at, updated_at) VALUES 
('欢迎使用个人博客系统', '这是一个使用Go语言、Gin框架和GORM开发的个人博客系统。\n\n功能特性：\n- 用户注册和登录\n- JWT身份认证\n- 文章的增删改查\n- 评论功能\n- 响应式前端界面\n\n开始你的博客之旅吧！', 1, NOW(), NOW()),
('Go语言Web开发入门', 'Go语言是一门现代化的编程语言，特别适合用于Web后端开发。\n\n本文将介绍：\n1. Gin框架的基本使用\n2. GORM数据库操作\n3. JWT身份认证\n4. RESTful API设计\n\n让我们一起学习Go语言Web开发！', 1, NOW(), NOW())
ON DUPLICATE KEY UPDATE title=title;

-- 插入示例评论
INSERT INTO comments (content, user_id, post_id, created_at, updated_at) VALUES 
('很棒的博客系统，界面简洁美观！', 2, 1, NOW(), NOW()),
('感谢分享，对Go语言初学者很有帮助。', 2, 2, NOW(), NOW())
ON DUPLICATE KEY UPDATE content=content;
