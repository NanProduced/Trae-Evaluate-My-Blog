-- 评论模块更新SQL
-- 包含评论表索引优化和mock评论数据

USE `my_blog_db`;

-- ==================== 索引优化 ====================

-- 评论表已有索引检查与优化
-- 为评论表添加常用查询索引以提高筛选性能

-- 按文章ID查询索引（已存在则忽略）
ALTER TABLE `tb_blog_comment` 
ADD INDEX `idx_blog_id` (`blog_id`) 
USING BTREE;

-- 按评论状态查询索引
ALTER TABLE `tb_blog_comment` 
ADD INDEX `idx_comment_status` (`comment_status`) 
USING BTREE;

-- 按评论时间查询索引（用于时间范围筛选）
ALTER TABLE `tb_blog_comment` 
ADD INDEX `idx_comment_create_time` (`comment_create_time`) 
USING BTREE;

-- 按邮箱查询索引（用于邮箱筛选）
ALTER TABLE `tb_blog_comment` 
ADD INDEX `idx_email` (`email`) 
USING BTREE;

-- 复合索引：状态+时间（常用组合查询）
ALTER TABLE `tb_blog_comment` 
ADD INDEX `idx_status_time` (`comment_status`, `comment_create_time`) 
USING BTREE;

-- ==================== Mock评论数据 ====================
-- 这些评论关联到现有的文章ID（1-4）

-- 清理可能已存在的mock数据（避免重复插入）
DELETE FROM `tb_blog_comment` WHERE `comment_id` > 26;

-- 文章1：我是十三 (About页面) 的评论
INSERT INTO `tb_blog_comment`(`comment_id`, `blog_id`, `commentator`, `email`, `website_url`, `comment_body`, `comment_create_time`, `commentator_ip`, `reply_body`, `reply_create_time`, `comment_status`, `is_deleted`) VALUES
(27, 1, '张三', 'zhangsan@example.com', 'https://zhangsan.blog.com', '博主写得真好，受益匪浅！', '2024-01-15 10:30:00', '192.168.1.101', '谢谢支持！', '2024-01-15 14:20:00', 1, 0),
(28, 1, '李四', 'lisi@gmail.com', '', '请问博主什么时候更新新文章？', '2024-01-18 16:45:00', '192.168.1.102', '', '2024-01-18 00:00:00', 0, 0),
(29, 1, '王五', 'wangwu@qq.com', 'http://wangwu.dev', '技术分享很到位，已收藏！', '2024-02-01 09:15:00', '192.168.1.103', '感谢收藏，欢迎常来！', '2024-02-01 11:30:00', 1, 0);

-- 文章2：文章总目录 的评论
INSERT INTO `tb_blog_comment`(`comment_id`, `blog_id`, `commentator`, `email`, `website_url`, `comment_body`, `comment_create_time`, `commentator_ip`, `reply_body`, `reply_create_time`, `comment_status`, `is_deleted`) VALUES
(30, 2, '赵六', 'zhaoliu@163.com', '', '这个目录整理得太棒了，学习路线很清晰！', '2024-02-10 14:20:00', '192.168.1.104', '', '2024-02-10 00:00:00', 0, 0),
(31, 2, '陈七', 'chenqi@outlook.com', 'https://chenqi.tech', 'SpringBoot系列写得很详细，对新手很友好', '2024-02-15 11:00:00', '192.168.1.105', '谢谢认可，会持续更新！', '2024-02-15 16:45:00', 1, 0);

-- 文章3：SSM整合系列 的评论
INSERT INTO `tb_blog_comment`(`comment_id`, `blog_id`, `commentator`, `email`, `website_url`, `comment_body`, `comment_create_time`, `commentator_ip`, `reply_body`, `reply_create_time`, `comment_status`, `is_deleted`) VALUES
(32, 3, '刘八', 'liuba@foxmail.com', '', 'SSM整合部分讲得很透彻，解决了我的困惑', '2024-02-20 08:30:00', '192.168.1.106', '很高兴能帮到你！', '2024-02-20 10:15:00', 1, 0),
(33, 3, '周九', 'zhoujiu@gmail.com', 'http://zhoujiu.io', 'AdminLTE3整合部分能否再详细一些？', '2024-02-25 19:45:00', '192.168.1.107', '', '2024-02-25 00:00:00', 0, 0),
(34, 3, '吴十', 'wushi@qq.com', '', '实战教程非常实用，已经应用到项目中了', '2024-03-01 13:20:00', '192.168.1.108', '实战是最好的学习方式！', '2024-03-01 15:30:00', 1, 0);

-- 文章4：SpringBoot系列教程 的评论
INSERT INTO `tb_blog_comment`(`comment_id`, `blog_id`, `commentator`, `email`, `website_url`, `comment_body`, `comment_create_time`, `commentator_ip`, `reply_body`, `reply_create_time`, `comment_status`, `is_deleted`) VALUES
(35, 4, '郑十一', 'zheng11@126.com', 'https://zheng11.dev', '23个实验跟着做了一遍，收获满满！', '2024-03-05 10:00:00', '192.168.1.109', '坚持做完真的很棒！', '2024-03-05 14:30:00', 1, 0),
(36, 4, '孙十二', 'sun12@example.com', '', 'Thymeleaf整合部分遇到点问题，可以请教吗？', '2024-03-10 16:20:00', '192.168.1.110', '', '2024-03-10 00:00:00', 0, 0),
(37, 4, '钱十三', 'qian13@gmail.com', 'http://qian13.blog', '从入门到实战，这套教程太完整了', '2024-03-15 09:45:00', '192.168.1.111', '感谢支持，会继续完善内容！', '2024-03-15 11:20:00', 1, 0);

-- 更多待审核评论（用于测试审核功能）
INSERT INTO `tb_blog_comment`(`comment_id`, `blog_id`, `commentator`, `email`, `website_url`, `comment_body`, `comment_create_time`, `commentator_ip`, `reply_body`, `reply_create_time`, `comment_status`, `is_deleted`) VALUES
(38, 2, '测试用户1', 'test1@qq.com', '', '这是一条待审核的评论内容', '2024-03-20 08:00:00', '192.168.1.200', '', '2024-03-20 00:00:00', 0, 0),
(39, 3, '测试用户2', 'test2@gmail.com', 'http://test2.com', '待审核状态的评论测试', '2024-03-21 14:30:00', '192.168.1.201', '', '2024-03-21 00:00:00', 0, 0),
(40, 4, '测试用户3', 'test3@163.com', '', '测试筛选功能的评论', '2024-03-22 11:15:00', '192.168.1.202', '', '2024-03-22 00:00:00', 0, 0);

-- ==================== 验证数据 ====================

-- 查看各文章评论统计
SELECT 
    b.blog_title,
    COUNT(c.comment_id) as comment_count,
    SUM(CASE WHEN c.comment_status = 0 THEN 1 ELSE 0 END) as pending_count,
    SUM(CASE WHEN c.comment_status = 1 THEN 1 ELSE 0 END) as approved_count
FROM tb_blog b
LEFT JOIN tb_blog_comment c ON b.blog_id = c.blog_id AND c.is_deleted = 0
WHERE b.is_deleted = 0
GROUP BY b.blog_id, b.blog_title;

-- 查看所有评论状态分布
SELECT 
    comment_status,
    COUNT(*) as count
FROM tb_blog_comment
WHERE is_deleted = 0
GROUP BY comment_status;
