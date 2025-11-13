-- 个人博客数据库设置脚本
-- Supabase URL: https://fqgasmwgrrqibntsfbdo.supabase.co

-- 1. 删除所有表（清理模式）
DROP TABLE IF EXISTS comments CASCADE;
DROP TABLE IF EXISTS post_tags CASCADE;
DROP TABLE IF EXISTS posts CASCADE;
DROP TABLE IF EXISTS tags CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- 2. 创建用户表
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email TEXT UNIQUE NOT NULL,
  username TEXT UNIQUE,
  display_name TEXT,
  avatar_url TEXT,
  bio TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. 创建分类表
CREATE TABLE categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  description TEXT,
  color TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4. 创建文章表
CREATE TABLE posts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  excerpt TEXT,
  slug TEXT UNIQUE NOT NULL,
  cover_image TEXT,
  status TEXT DEFAULT 'draft', -- draft, published, archived
  category_id UUID REFERENCES categories(id),
  author_id UUID REFERENCES users(id) NOT NULL,
  published_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 5. 创建标签表
CREATE TABLE tags (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 6. 创建文章标签关联表
CREATE TABLE post_tags (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  post_id UUID REFERENCES posts(id) ON DELETE CASCADE,
  tag_id UUID REFERENCES tags(id) ON DELETE CASCADE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(post_id, tag_id)
);

-- 7. 创建评论表
CREATE TABLE comments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content TEXT NOT NULL,
  post_id UUID REFERENCES posts(id) ON DELETE CASCADE,
  author_id UUID REFERENCES users(id),
  parent_id UUID REFERENCES comments(id),
  status TEXT DEFAULT 'pending', -- pending, approved, rejected
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 8. 插入初始数据
-- 创建默认用户
INSERT INTO users (email, username, display_name, bio) VALUES 
('admin@blog.com', 'admin', '博客管理员', '这是我的个人博客空间');

-- 创建默认分类
INSERT INTO categories (name, slug, description, color) VALUES 
('技术', 'technology', '技术相关文章', '#48bb78'),
('生活', 'life', '生活感悟分享', '#4299e1'),
('思考', 'thoughts', '思想与哲学', '#9f7aea'),
('教程', 'tutorials', '学习教程', '#ed8936'),
('项目', 'projects', '项目展示', '#f56565');

-- 9. 创建示例文章
INSERT INTO posts (title, content, excerpt, slug, status, category_id, author_id, published_at) VALUES 
('前端开发的最佳实践', 
'在现代前端开发中，代码规范和性能优化是至关重要的。本文将分享一些实用的最佳实践。',
'探讨现代前端开发中的代码规范和性能优化技巧...',
'frontend-best-practices',
'published',
(SELECT id FROM categories WHERE slug = 'technology'),
(SELECT id FROM users WHERE username = 'admin'),
NOW()
);

-- 10. 插入更多用户数据（在插入文章之前）
INSERT INTO users (email, username, display_name, bio) VALUES 
('user1@example.com', 'user1', '技术爱好者', '热爱前端技术和用户体验设计'),
('user2@example.com', 'user2', '生活博主', '分享生活中的点点滴滴'),
('user3@example.com', 'user3', '摄影师', '用镜头记录美好瞬间');

-- 11. 插入更多标签
INSERT INTO tags (name, slug) VALUES 
('JavaScript', 'javascript'),
('React', 'react'),
('Vue', 'vue'),
('CSS', 'css'),
('HTML', 'html'),
('Node.js', 'nodejs'),
('数据库', 'database'),
('性能优化', 'performance'),
('响应式设计', 'responsive'),
('TypeScript', 'typescript');

-- 12. 插入更多文章（使用已创建的用户）
INSERT INTO posts (title, content, excerpt, slug, status, category_id, author_id, published_at) VALUES 
('React Hooks 深入解析', 
'React Hooks 是 React 16.8 引入的重要特性，它让我们可以在函数组件中使用状态和其他 React 特性。本文将详细解析各种 Hook 的使用场景和最佳实践。

## useState Hook
useState 是最基础的 Hook，用于在函数组件中添加状态管理。

## useEffect Hook
effect Hook 用于处理副作用，如数据获取、订阅等。

## useContext Hook
useContext 让我们能够在组件树中轻松传递数据。',
'深入理解 React Hooks 的使用方法和最佳实践',
'react-hooks-deep-dive',
'published',
(SELECT id FROM categories WHERE slug = 'technology'),
(SELECT id FROM users WHERE username = 'user1'),
NOW() - INTERVAL '2 days'),

('现代 CSS 布局技巧',
'随着 CSS Grid 和 Flexbox 的普及，网页布局变得更加灵活和强大。本文将介绍一些实用的 CSS 布局技巧。

## Flexbox 布局
Flexbox 非常适合一维布局，比如导航栏、卡片布局等。

## Grid 布局
Grid 布局适合复杂的二维布局，可以精确控制行列。

## 响应式设计
使用媒体查询和相对单位实现响应式布局。',
'掌握现代 CSS 布局技术，打造响应式网页设计',
'modern-css-layout',
'published',
(SELECT id FROM categories WHERE slug = 'technology'),
(SELECT id FROM users WHERE username = 'user1'),
NOW() - INTERVAL '5 days'),

('每日生活中的小确幸',
'生活中的美好往往藏在细微之处。从清晨的第一缕阳光到晚间的一杯热茶，这些都是值得珍惜的小确幸。

## 早晨的仪式感
早起一杯温水，简单的拉伸运动，给自己一个平静的开始。

## 午后的时光
午后的阳光总是特别温暖，适合阅读或小憩。

## 晚间的放松
晚上是反思和放松的时间，整理一天的心情。',
'发现并珍惜生活中的美好瞬间，提升幸福感',
'daily-life-happiness',
'published',
(SELECT id FROM categories WHERE slug = 'life'),
(SELECT id FROM users WHERE username = 'user2'),
NOW() - INTERVAL '3 days'),

('如何保持高效学习',
'高效学习不仅仅是投入更多时间，更重要的是方法和策略。本文将分享一些实用的学习技巧。

## 番茄工作法
25分钟专注学习，5分钟休息的循环模式。

## 主动回忆
学习后主动回忆所学内容，加深记忆。

## 间隔重复
根据记忆曲线安排复习时间。',
'提升学习效率的方法和技巧分享',
'efficient-learning-methods',
'published',
(SELECT id FROM categories WHERE slug = 'thoughts'),
(SELECT id FROM users WHERE username = 'admin'),
NOW() - INTERVAL '1 day'),

('TypeScript 入门指南',
'TypeScript 是 JavaScript 的超集，为 JavaScript 添加了静态类型检查。本文将从基础开始介绍 TypeScript。

## 基础类型
学习 TypeScript 的基本数据类型。

## 接口和类
掌握面向对象编程在 TypeScript 中的应用。

## 泛型编程
了解泛型在 TypeScript 中的使用方法。',
'TypeScript 基础知识和使用入门',
'typescript-beginners-guide',
'published',
(SELECT id FROM categories WHERE slug = 'tutorials'),
(SELECT id FROM users WHERE username = 'user1'),
NOW()),

('我的第一个开源项目',
'这是我参与的第一个开源项目，学到了很多关于协作开发的经验。

## 项目背景
项目是一个简单的任务管理工具，使用 React 和 Node.js 开发。

## 技术栈
前端使用 React + TypeScript，后端使用 Express + MongoDB。

## 收获与反思
通过这个项目，我学会了 Git 协作、代码审查等技能。',
'参与开源项目的经历和收获分享',
'first-open-source-project',
'published',
(SELECT id FROM categories WHERE slug = 'projects'),
(SELECT id FROM users WHERE username = 'user3'),
NOW() - INTERVAL '4 days');

-- 13. 添加文章标签关联
INSERT INTO post_tags (post_id, tag_id) VALUES 
((SELECT id FROM posts WHERE slug = 'frontend-best-practices'), (SELECT id FROM tags WHERE slug = 'javascript')),
((SELECT id FROM posts WHERE slug = 'frontend-best-practices'), (SELECT id FROM tags WHERE slug = 'css')),
((SELECT id FROM posts WHERE slug = 'frontend-best-practices'), (SELECT id FROM tags WHERE slug = 'html')),
((SELECT id FROM posts WHERE slug = 'react-hooks-deep-dive'), (SELECT id FROM tags WHERE slug = 'react')),
((SELECT id FROM posts WHERE slug = 'react-hooks-deep-dive'), (SELECT id FROM tags WHERE slug = 'javascript')),
((SELECT id FROM posts WHERE slug = 'modern-css-layout'), (SELECT id FROM tags WHERE slug = 'css')),
((SELECT id FROM posts WHERE slug = 'modern-css-layout'), (SELECT id FROM tags WHERE slug = 'responsive')),
((SELECT id FROM posts WHERE slug = 'typescript-beginners-guide'), (SELECT id FROM tags WHERE slug = 'typescript')),
((SELECT id FROM posts WHERE slug = 'typescript-beginners-guide'), (SELECT id FROM tags WHERE slug = 'javascript')),
((SELECT id FROM posts WHERE slug = 'first-open-source-project'), (SELECT id FROM tags WHERE slug = 'react')),
((SELECT id FROM posts WHERE slug = 'first-open-source-project'), (SELECT id FROM tags WHERE slug = 'nodejs'));

-- 14. 添加示例评论
INSERT INTO comments (content, post_id, author_id, status) VALUES 
('这篇文章对我帮助很大，感谢分享！', 
(SELECT id FROM posts WHERE slug = 'frontend-best-practices'),
(SELECT id FROM users WHERE username = 'user2'),
'approved'),

('React Hooks 确实改变了开发方式，值得深入学习',
(SELECT id FROM posts WHERE slug = 'react-hooks-deep-dive'),
(SELECT id FROM users WHERE username = 'user1'),
'approved'),

('CSS Grid 布局很实用，期待更多案例分享',
(SELECT id FROM posts WHERE slug = 'modern-css-layout'),
(SELECT id FROM users WHERE username = 'user3'),
'approved'),

('生活中的小确幸让人感到温暖',
(SELECT id FROM posts WHERE slug = 'daily-life-happiness'),
(SELECT id FROM users WHERE username = 'admin'),
'approved');

-- 15. 启用行级安全策略 (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE post_tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE comments ENABLE ROW LEVEL SECURITY;

-- 11. 启用行级安全策略 (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE post_tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE comments ENABLE ROW LEVEL SECURITY;

-- 12. 创建安全策略
-- 允许任何人读取已发布的文章
CREATE POLICY "任何人都可以读取已发布文章" ON posts
FOR SELECT USING (status = 'published');

-- 允许任何人读取分类
CREATE POLICY "任何人都可以读取分类" ON categories
FOR SELECT USING (true);

-- 允许任何人读取标签
CREATE POLICY "任何人都可以读取标签" ON tags
FOR SELECT USING (true);

-- 允许任何人读取评论
CREATE POLICY "任何人都可以读取已批准评论" ON comments
FOR SELECT USING (status = 'approved');

-- 13. 创建索引优化查询性能
CREATE INDEX idx_posts_status ON posts(status);
CREATE INDEX idx_posts_category ON posts(category_id);
CREATE INDEX idx_posts_author ON posts(author_id);
CREATE INDEX idx_posts_published ON posts(published_at);
CREATE INDEX idx_post_tags_post ON post_tags(post_id);
CREATE INDEX idx_post_tags_tag ON post_tags(tag_id);

-- 14. 数据统计信息
SELECT '数据库设置完成！' as message;
SELECT 
    (SELECT COUNT(*) FROM users) as 用户数量,
    (SELECT COUNT(*) FROM posts) as 文章数量,
    (SELECT COUNT(*) FROM categories) as 分类数量,
    (SELECT COUNT(*) FROM tags) as 标签数量,
    (SELECT COUNT(*) FROM comments) as 评论数量;