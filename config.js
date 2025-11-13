// Supabase 配置
const SUPABASE_URL = 'https://fqgasmwgrrqibntsfbdo.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZxZ2FzbXdncnJxaWJudHNmYmRvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE1MTQwOTcsImV4cCI6MjA3NzA5MDA5N30.fNwWpA-yjwQz75niCsrBbG9UVl4xVcnXkkFWZUsrSd8';

// 初始化 Supabase 客户端
const { createClient } = supabase;
const supabaseClient = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

// API 接口
const API = {
    // 获取所有已发布的文章
    async getPosts() {
        const { data, error } = await supabaseClient
            .from('posts')
            .select(`
                *,
                categories!inner(*),
                users(display_name, avatar_url)
            `)
            .eq('status', 'published')
            .order('published_at', { ascending: false });
            
        if (error) {
            console.error('获取文章失败:', error);
            return [];
        }
        return data || [];
    },

    // 获取单个文章详情
    async getPost(slug) {
        const { data, error } = await supabaseClient
            .from('posts')
            .select(`
                *,
                categories(name, color),
                users(display_name, avatar_url),
                post_tags(tags(name, slug))
            `)
            .eq('slug', slug)
            .eq('status', 'published')
            .single();
            
        if (error) {
            console.error('获取文章详情失败:', error);
            return null;
        }
        return data;
    },

    // 获取所有分类
    async getCategories() {
        const { data, error } = await supabaseClient
            .from('categories')
            .select('*')
            .order('name');
            
        if (error) {
            console.error('获取分类失败:', error);
            return [];
        }
        return data || [];
    },

    // 根据分类获取文章
    async getPostsByCategory(categorySlug) {
        const { data, error } = await supabaseClient
            .from('posts')
            .select(`
                *,
                categories(name, color),
                users(display_name, avatar_url)
            `)
            .eq('status', 'published')
            .eq('categories.slug', categorySlug)
            .order('published_at', { ascending: false });
            
        if (error) {
            console.error('获取分类文章失败:', error);
            return [];
        }
        return data || [];
    },

    // 获取文章评论
    async getComments(postId) {
        const { data, error } = await supabaseClient
            .from('comments')
            .select(`
                *,
                users(display_name, avatar_url)
            `)
            .eq('post_id', postId)
            .eq('status', 'approved')
            .order('created_at', { ascending: true });
            
        if (error) {
            console.error('获取评论失败:', error);
            return [];
        }
        return data || [];
    },

    // 提交评论
    async submitComment(postId, content, authorName, authorEmail) {
        const { data, error } = await supabaseClient
            .from('comments')
            .insert([
                {
                    post_id: postId,
                    content: content,
                    author_name: authorName,
                    author_email: authorEmail,
                    status: 'pending'
                }
            ]);
            
        if (error) {
            console.error('提交评论失败:', error);
            return false;
        }
        return true;
    }
};

// 工具函数
const Utils = {
    // 格式化日期
    formatDate(dateString) {
        const date = new Date(dateString);
        return date.toLocaleDateString('zh-CN', {
            year: 'numeric',
            month: 'long',
            day: 'numeric'
        });
    },

    // 生成随机颜色
    getRandomColor() {
        const colors = ['#48bb78', '#4299e1', '#9f7aea', '#ed8936', '#f56565'];
        return colors[Math.floor(Math.random() * colors.length)];
    },

    // 截断文本
    truncateText(text, maxLength = 100) {
        if (text.length <= maxLength) return text;
        return text.substring(0, maxLength) + '...';
    }
};

// 导出全局变量
window.SUPABASE_CONFIG = {
    client: supabaseClient,
    api: API,
    utils: Utils
};