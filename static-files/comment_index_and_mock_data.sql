USE `my_blog_db`;

-- 评论表索引优化
CREATE INDEX idx_blog_id ON tb_blog_comment(blog_id);
CREATE INDEX idx_comment_status ON tb_blog_comment(comment_status);
CREATE INDEX idx_email ON tb_blog_comment(email);
CREATE INDEX idx_create_time ON tb_blog_comment(comment_create_time);
CREATE INDEX idx_is_deleted ON tb_blog_comment(is_deleted);

-- 清空原有评论数据并重置自增ID
DELETE FROM tb_blog_comment;
ALTER TABLE tb_blog_comment AUTO_INCREMENT = 1;

-- Mock评论数据 (关联blog_id: 1=我是十三, 2=文章总目录, 3=SSM整合, 4=SpringBoot)
INSERT INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted) VALUES
(1, '张三', 'zhangsan@example.com', 'https://zhangsan.com', '这篇文章写得很棒，学习到了很多！', '2024-01-15 10:30:00', '192.168.1.100', '感谢您的支持和认可！', '2024-01-15 14:20:00', 1, 0),
(1, '李四', 'lisi@test.com', '', '博主的文章对我帮助很大，谢谢分享！', '2024-01-16 09:15:00', '192.168.1.101', '', '2024-01-16 09:15:00', 0, 0),
(2, '王五', 'wangwu@example.com', 'https://wangwu.github.io', '非常实用的文章目录，收藏了！', '2024-01-17 15:45:00', '192.168.1.102', '收藏就是最好的支持！', '2024-01-17 18:30:00', 1, 0),
(3, '赵六', 'zhaoliu@test.com', '', 'SSM整合的讲解非常清晰，期待更多教程！', '2024-01-18 11:20:00', '192.168.1.103', '', '2024-01-18 11:20:00', 1, 0),
(3, '陈七', 'chenqi@example.com', '', '跟着教程做了一遍，受益匪浅！', '2024-01-19 16:00:00', '192.168.1.104', '', '2024-01-19 16:00:00', 0, 0),
(4, '周八', 'zhouba@test.com', 'https://zhouba.io', 'SpringBoot教程很详细，新手也能看懂！', '2024-01-20 08:30:00', '192.168.1.105', '感谢反馈，会继续更新！', '2024-01-20 10:00:00', 1, 0),
(4, '吴九', 'test@example.com', '', '请问这个项目的源码在哪里下载？', '2024-01-21 13:40:00', '192.168.1.106', '', '2024-01-21 13:40:00', 0, 0),
(2, '郑十', 'zhengshi@test.com', '', '请问有Spring Boot相关的文章吗？', '2024-02-01 10:00:00', '192.168.1.107', '有的，请参考SpringBoot系列教程！', '2024-02-01 12:30:00', 1, 0),
(3, '学习中', 'learning@example.com', '', '博主能出一个easyUI的专栏吗？求更新！', '2024-02-10 09:00:00', '192.168.1.108', '', '2024-02-10 09:00:00', 0, 0),
(4, '小白', 'xiaobai@test.com', 'https://xiaobai.dev', '第一篇文章，mark一下开始学习！', '2024-02-14 20:00:00', '192.168.1.109', '加油！坚持学习就会有收获！', '2024-02-14 21:00:00', 1, 0);
