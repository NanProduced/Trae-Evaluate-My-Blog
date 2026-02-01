-- 评论管理功能优化 - 数据库索引和测试数据

-- 创建索引优化查询性能
CREATE INDEX idx_blog_comment_create_time ON tb_blog_comment(comment_create_time);
CREATE INDEX idx_blog_comment_email ON tb_blog_comment(email);
CREATE INDEX idx_blog_comment_status ON tb_blog_comment(comment_status);
CREATE INDEX idx_blog_comment_blog_id ON tb_blog_comment(blog_id);

-- 创建复合索引优化组合查询
CREATE INDEX idx_blog_comment_multi ON tb_blog_comment(comment_create_time, comment_status, email);

-- 为tb_blog表的标题创建索引，优化文章标题搜索
CREATE INDEX idx_blog_title ON tb_blog(blog_title);

-- Mock评论测试数据（5-10条）
-- 这些数据关联到现有的blog_id，确保外键完整性

-- 关联到blog_id=1的评论（关于我页面）
INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(1, '张三', 'zhangsan@example.com', '', '这个博客写得很好，学到了很多知识！', '2024-01-15 10:30:00', '192.168.1.100', '', '2024-01-15 10:30:00', 1, 0);

INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(1, '李四', 'lisi@test.com', 'https://lisi.com', '博主的分享很有价值，期待更多技术文章。', '2024-01-16 14:20:30', '192.168.1.101', '感谢支持，我会继续分享的！', '2024-01-16 15:00:00', 1, 0);

-- 关联到blog_id=2的评论（假设存在）
INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(2, '王五', 'wangwu@demo.com', '', '这篇文章写得很详细，解决了我的问题。', '2024-01-18 09:15:45', '192.168.1.102', '', '2024-01-18 09:15:45', 0, 0);

INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(2, '赵六', 'zhaoliu@sample.com', 'https://zhaoliu.com', '代码示例很实用，感谢博主的分享。', '2024-01-20 16:45:20', '192.168.1.103', '', '2024-01-20 16:45:20', 1, 0);

-- 关联到blog_id=3的评论（假设存在）
INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(3, '孙七', 'sunqi@email.com', '', '这个解决方案太棒了！', '2024-01-22 11:30:15', '192.168.1.104', '很高兴能帮到你！', '2024-01-22 12:00:00', 1, 0);

INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(3, '周八', 'zhouba@web.com', 'https://zhouba.com', '有个问题想请教一下，能详细解释一下吗？', '2024-01-25 13:20:30', '192.168.1.105', '', '2024-01-25 13:20:30', 0, 0);

-- 关联到blog_id=4的评论（假设存在）
INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(4, '吴九', 'wujiu@tech.com', '', '博主的技术深度很厉害，学习了。', '2024-01-28 08:45:10', '192.168.1.106', '过奖了，互相学习！', '2024-01-28 09:15:00', 1, 0);

INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(4, '郑十', 'zhengshi@coder.com', 'https://zhengshi.com', '这个项目的架构设计很有意思。', '2024-02-01 15:30:45', '192.168.1.107', '', '2024-02-01 15:30:45', 1, 0);

-- 关联到blog_id=5的评论（假设存在）
INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES 
(5, '钱十一', 'qianshiyi@dev.com', '', '希望能看到更多关于性能优化的文章。', '2024-02-05 10:10:20', '192.168.1.108', '好的，我会考虑写相关文章。', '2024-02-05 10:30:00', 1, 0);