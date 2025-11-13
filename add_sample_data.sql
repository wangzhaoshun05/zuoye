-- 向个人博客数据库添加更多示例数据
-- 此脚本用于向已存在的数据库结构中添加丰富的测试数据

-- 1. 添加更多用户数据
INSERT INTO users (email, username, display_name, bio) VALUES 
('developer@example.com', 'devmaster', '全栈开发者', '热爱编程和技术分享'),
('designer@example.com', 'designer', 'UI/UX设计师', '专注于用户体验和界面设计'),
('writer@example.com', 'writer', '自由撰稿人', '用文字记录生活和技术');

-- 2. 添加更多技术标签
INSERT INTO tags (name, slug) VALUES 
('Webpack', 'webpack'),
('Vite', 'vite'),
('Next.js', 'nextjs'),
('Nuxt.js', 'nuxtjs'),
('Sass', 'sass'),
('Less', 'less'),
('Bootstrap', 'bootstrap'),
('Tailwind', 'tailwind'),
('Git', 'git'),
('Docker', 'docker');

-- 3. 添加更多技术文章（使用已存在的用户）
INSERT INTO posts (title, content, excerpt, slug, status, category_id, author_id, published_at) VALUES 
('Webpack 配置优化指南',
'Webpack 是现代前端开发中不可或缺的构建工具。本文将分享一些实用的配置优化技巧。

## 代码分割
合理配置代码分割，提升应用加载性能。

## 缓存优化
利用缓存策略减少构建时间。

## Tree Shaking
移除未使用的代码，减小打包体积。',
'Webpack 构建工具的配置优化和性能调优',
'webpack-config-optimization',
'published',
(SELECT id FROM categories WHERE slug = 'technology'),
(SELECT id FROM users WHERE username = 'admin'),
NOW() - INTERVAL '7 days'),

('Tailwind CSS 实用技巧',
'Tailwind CSS 是一个功能类优先的 CSS 框架。本文将介绍一些实用的开发技巧。

## 响应式设计
使用 Tailwind 的响应式前缀创建适配不同屏幕的布局。

## 自定义配置
根据项目需求定制 Tailwind 的主题和组件。

## 性能优化
优化打包体积，减少不必要的样式。',
'Tailwind CSS 框架的使用技巧和最佳实践',
'tailwind-css-tips',
'published',
(SELECT id FROM categories WHERE slug = 'technology'),
(SELECT id FROM users WHERE username = 'user1'),
NOW() - INTERVAL '6 days'),

('Git 工作流与团队协作',
'Git 是团队协作开发的核心工具。本文介绍几种常见的 Git 工作流。

## Feature Branch 工作流
为每个新功能创建独立分支开发。

## Git Flow 工作流
标准化的分支管理策略。

## GitHub Flow 工作流
简化的分支策略，适合持续集成。',
'Git 版本控制工具的工作流和团队协作规范',
'git-workflow-collaboration',
'published',
(SELECT id FROM categories WHERE slug = 'tutorials'),
(SELECT id FROM users WHERE username = 'admin'),
NOW() - INTERVAL '8 days'),

('旅行摄影心得分享',
'旅行不仅是放松，更是创作的源泉。分享一些旅行摄影的心得体会。

## 光线把握
不同时间的光线效果各具特色。

## 构图技巧
运用三分法、引导线等构图原则。

## 后期处理
简单的后期处理让照片更出彩。',
'旅行摄影的经验分享和技巧总结',
'travel-photography-tips',
'published',
(SELECT id FROM categories WHERE slug = 'life'),
(SELECT id FROM users WHERE username = 'user3'),
NOW() - INTERVAL '10 days'),

('深度思考：时间管理',
'时间是我们最宝贵的资源。本文探讨如何更有效地管理时间。

## 优先级排序
区分重要和紧急的任务。

## 专注力管理
减少干扰，提高工作效率。

## 复盘反思
定期回顾和调整时间分配。',
'时间管理的方法论和个人实践心得',
'time-management-deep-thinking',
'published',
(SELECT id FROM categories WHERE slug = 'thoughts'),
(SELECT id FROM users WHERE username = 'user2'),
NOW() - INTERVAL '9 days'),

('开源项目贡献指南',
'参与开源项目是提升技能的好方法。本文分享如何开始开源贡献。

## 寻找项目
选择适合自己技能水平的项目。

## 阅读文档
理解项目架构和贡献规范。

## 提交 Pull Request
遵循项目的代码审查流程。',
'如何参与开源项目并做出有意义的贡献',
'open-source-contribution-guide',
'published',
(SELECT id FROM categories WHERE slug = 'projects'),
(SELECT id FROM users WHERE username = 'admin'),
NOW() - INTERVAL '11 days');

-- 4. 添加文章标签关联
INSERT INTO post_tags (post_id, tag_id) VALUES 
((SELECT id FROM posts WHERE slug = 'webpack-config-optimization'), (SELECT id FROM tags WHERE slug = 'webpack')),
((SELECT id FROM posts WHERE slug = 'webpack-config-optimization'), (SELECT id FROM tags WHERE slug = 'javascript')),
((SELECT id FROM posts WHERE slug = 'tailwind-css-tips'), (SELECT id FROM tags WHERE slug = 'tailwind')),
((SELECT id FROM posts WHERE slug = 'tailwind-css-tips'), (SELECT id FROM tags WHERE slug = 'css')),
((SELECT id FROM posts WHERE slug = 'git-workflow-collaboration'), (SELECT id FROM tags WHERE slug = 'git')),
((SELECT id FROM posts WHERE slug = 'travel-photography-tips'), (SELECT id FROM tags WHERE slug = 'life')),
((SELECT id FROM posts WHERE slug = 'time-management-deep-thinking'), (SELECT id FROM tags WHERE slug = 'thoughts')),
((SELECT id FROM posts WHERE slug = 'open-source-contribution-guide'), (SELECT id FROM tags WHERE slug = 'git'));

-- 5. 添加更多评论数据
INSERT INTO comments (content, post_id, author_id, status) VALUES 
('Webpack 配置确实需要优化，感谢分享这些技巧！',
(SELECT id FROM posts WHERE slug = 'webpack-config-optimization'),
(SELECT id FROM users WHERE username = 'user1'),
'approved'),

('Tailwind 框架用起来很顺手，期待更多实用案例',
(SELECT id FROM posts WHERE slug = 'tailwind-css-tips'),
(SELECT id FROM users WHERE username = 'designer'),
'approved'),

('Git 工作流对团队协作真的很重要，学到了很多',
(SELECT id FROM posts WHERE slug = 'git-workflow-collaboration'),
(SELECT id FROM users WHERE username = 'user2'),
'approved'),

('旅行摄影的建议很实用，下次旅行试试',
(SELECT id FROM posts WHERE slug = 'travel-photography-tips'),
(SELECT id FROM users WHERE username = 'admin'),
'approved'),

('时间管理是每个人都应该学习的技能',
(SELECT id FROM posts WHERE slug = 'time-management-deep-thinking'),
(SELECT id FROM users WHERE username = 'user3'),
'approved'),

('开源贡献是提升技能的好途径，感谢指导',
(SELECT id FROM posts WHERE slug = 'open-source-contribution-guide'),
(SELECT id FROM users WHERE username = 'devmaster'),
'approved');

-- 6. 添加回复评论（嵌套评论）
INSERT INTO comments (content, post_id, author_id, parent_id, status) VALUES 
('特别是代码分割部分，对大型项目很有帮助',
(SELECT id FROM posts WHERE slug = 'webpack-config-optimization'),
(SELECT id FROM users WHERE username = 'devmaster'),
(SELECT id FROM comments WHERE content = 'Webpack 配置确实需要优化，感谢分享这些技巧！'),
'approved'),

('可以多分享一些实际的 Tailwind 项目案例',
(SELECT id FROM posts WHERE slug = 'tailwind-css-tips'),
(SELECT id FROM users WHERE username = 'user1'),
(SELECT id FROM comments WHERE content = 'Tailwind 框架用起来很顺手，期待更多实用案例'),
'approved');

-- 7. 数据插入完成提示
SELECT '示例数据添加完成！' as message;
SELECT 
    (SELECT COUNT(*) FROM users) as 总用户数,
    (SELECT COUNT(*) FROM posts) as 总文章数,
    (SELECT COUNT(*) FROM tags) as 总标签数,
    (SELECT COUNT(*) FROM comments) as 总评论数;