-- 添加索引以优化筛选性能
ALTER TABLE tb_blog_comment ADD INDEX idx_blog_id (blog_id);
ALTER TABLE tb_blog_comment ADD INDEX idx_comment_status (comment_status);
ALTER TABLE tb_blog_comment ADD INDEX idx_comment_create_time (comment_create_time);
ALTER TABLE tb_blog_comment ADD INDEX idx_email (email);

-- 插入测试评论数据
-- 假设已有文章ID为1,2,3,4,5
INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, comment_status, is_deleted) VALUES
(1, '张三', 'zhangsan@example.com', 'https://example.com', '这是一篇很棒的文章！', '2026-01-01 10:00:00', '192.168.1.1', 1, 0),
(1, '李四', 'lisi@example.com', 'https://example.com', '学习了很多知识，感谢分享！', '2026-01-02 14:30:00', '192.168.1.2', 1, 0),
(2, '王五', 'wangwu@example.com', 'https://example.com', '期待更多相关内容！', '2026-01-03 09:15:00', '192.168.1.3', 0, 0),
(3, '赵六', 'zhaoliu@example.com', 'https://example.com', '文章内容很实用，点赞！', '2026-01-04 16:45:00', '192.168.1.4', 1, 0),
(3, '孙七', 'sunqi@example.com', 'https://example.com', '请问有相关的源码吗？', '2026-01-05 11:20:00', '192.168.1.5', 0, 0),
(4, '周八', 'zhouba@example.com', 'https://example.com', '写得非常详细，容易理解。', '2026-01-06 15:00:00', '192.168.1.6', 1, 0),
(5, '吴九', 'wujiu@example.com', 'https://example.com', '感谢作者的分享！', '2026-01-07 08:30:00', '192.168.1.7', 1, 0),
(5, '郑十', 'zhengshi@example.com', 'https://example.com', '希望能继续更新！', '2026-01-08 13:10:00', '192.168.1.8', 0, 0);