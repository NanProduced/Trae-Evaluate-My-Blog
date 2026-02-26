-- 评论管理功能增强 SQL
-- 包含评论索引和 mock 评论数据

USE `my_blog_db`;

-- 添加评论表索引以优化查询性能
CREATE INDEX idx_comment_blog_id ON tb_blog_comment(blog_id);
CREATE INDEX idx_comment_status ON tb_blog_comment(comment_status);
CREATE INDEX idx_comment_email ON tb_blog_comment(email);
CREATE INDEX idx_comment_create_time ON tb_blog_comment(comment_create_time);
CREATE INDEX idx_comment_deleted ON tb_blog_comment(is_deleted);

-- 插入 mock 评论数据（关联到现有文章）
-- 文章ID 1: 我是十三
-- 文章ID 2: 文章总目录
-- 文章ID 3: Spring+SpringMVC+MyBatis整合系列
-- 文章ID 4: SpringBoot系列教程

INSERT INTO `tb_blog_comment`(`blog_id`, `commentator`, `email`, `website_url`, `comment_body`, `comment_create_time`, `commentator_ip`, `reply_body`, `reply_create_time`, `comment_status`, `is_deleted`) VALUES 
(1, '张三', 'zhangsan@example.com', 'https://zhangsan.com', '博主的文章写得真好，学到了很多！', '2024-01-15 10:30:00', '192.168.1.100', '谢谢支持！', '2024-01-15 11:00:00', 1, 0),
(1, '李四', 'lisi@example.com', '', '期待博主更新更多内容', '2024-01-16 14:20:00', '192.168.1.101', '', '2024-01-16 14:20:00', 0, 0),
(2, '王五', 'wangwu@example.com', 'https://wangwu.net', '这个系列教程非常实用，已经分享给朋友了', '2024-01-18 09:15:00', '192.168.1.102', '感谢分享！', '2024-01-18 10:30:00', 1, 0),
(2, '赵六', 'zhaoliu@example.com', '', '请问第10课的文件上传功能有详细说明吗？', '2024-01-19 16:45:00', '192.168.1.103', '', '2024-01-19 16:45:00', 0, 0),
(3, '孙七', 'sunqi@example.com', 'https://sunqi.org', 'SSM整合进阶篇的内容很深入，解决了我的很多疑惑', '2024-01-20 11:30:00', '192.168.1.104', '很高兴对你有帮助！', '2024-01-20 12:00:00', 1, 0),
(3, '周八', 'zhouba@example.com', '', '希望能多出一些实战案例', '2024-01-21 15:20:00', '192.168.1.105', '', '2024-01-21 15:20:00', 0, 0),
(4, '吴九', 'wujiu@example.com', 'https://wujiu.com', 'SpringBoot系列教程太棒了，从入门到实战都有', '2024-01-22 10:10:00', '192.168.1.106', '谢谢鼓励！', '2024-01-22 10:40:00', 1, 0),
(4, '郑十', 'zhengshi@example.com', '', '第13课MyBatis整合的部分讲得很清楚', '2024-01-23 13:50:00', '192.168.1.107', '', '2024-01-23 13:50:00', 0, 0),
(1, '钱十一', 'qianshiyi@example.com', 'https://qianshiyi.net', '博主的技术博客质量很高，经常来看', '2024-01-24 09:00:00', '192.168.1.108', '欢迎常来！', '2024-01-24 09:30:00', 1, 0),
(2, '陈十二', 'chenshier@example.com', '', '希望能增加一些高级主题的内容', '2024-01-25 17:30:00', '192.168.1.109', '', '2024-01-25 17:30:00', 0, 0);
