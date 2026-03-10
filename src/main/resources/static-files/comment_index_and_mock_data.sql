-- 评论表索引优化
ALTER TABLE tb_blog_comment ADD INDEX idx_blog_id (blog_id);
ALTER TABLE tb_blog_comment ADD INDEX idx_comment_status (comment_status);
ALTER TABLE tb_blog_comment ADD INDEX idx_create_time (comment_create_time);
ALTER TABLE tb_blog_comment ADD INDEX idx_email (email);
ALTER TABLE tb_blog_comment ADD INDEX idx_is_deleted (is_deleted);

-- 插入mock文章数据（用于关联评论）
-- 使用INSERT IGNORE避免重复插入，不指定blog_id让数据库自动生成
INSERT IGNORE INTO tb_blog (blog_title, blog_sub_url, blog_cover_image, blog_category_id, blog_category_name, blog_tags, blog_status, blog_views, enable_comment, is_deleted, create_time, update_time, blog_content)
VALUES 
('Spring Boot入门教程', 'spring-boot-intro', '/admin/dist/img/rand/1.jpg', 1, '技术', 'Spring Boot,Java', 1, 100, 1, 0, NOW(), NOW(), '这是一篇关于Spring Boot的入门教程...'),
('Vue.js实战指南', 'vuejs-practice', '/admin/dist/img/rand/2.jpg', 1, '技术', 'Vue.js,JavaScript', 1, 200, 1, 0, NOW(), NOW(), 'Vue.js实战指南内容...'),
('MySQL性能优化', 'mysql-performance', '/admin/dist/img/rand/3.jpg', 1, '技术', 'MySQL,数据库', 1, 150, 1, 0, NOW(), NOW(), 'MySQL性能优化内容...'),
('生活随笔', 'life-essay', '/admin/dist/img/rand/4.jpg', 2, '生活', '生活,随笔', 1, 80, 1, 0, NOW(), NOW(), '生活随笔内容...'),
('读书笔记', 'book-notes', '/admin/dist/img/rand/5.jpg', 3, '读书', '读书,笔记', 1, 120, 1, 0, NOW(), NOW(), '读书笔记内容...');

-- 插入mock评论数据
-- 使用子查询获取文章id，避免硬编码
INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '张三', 'zhangsan@example.com', 'https://zhangsan.com', '写得很详细，对初学者很有帮助！', NOW(), '192.168.1.1', NULL, NULL, 1, 0 FROM tb_blog WHERE blog_title = 'Spring Boot入门教程' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '李四', 'lisi@example.com', '', '请问Spring Boot和Spring MVC有什么区别？', NOW(), '192.168.1.2', 'Spring Boot是自动配置的Spring MVC，简化了配置流程', NOW(), 1, 0 FROM tb_blog WHERE blog_title = 'Spring Boot入门教程' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '王五', 'wangwu@example.com', 'https://wangwu.org', '期待更多这样的教程！', NOW(), '192.168.1.3', NULL, NULL, 0, 0 FROM tb_blog WHERE blog_title = 'Spring Boot入门教程' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '赵六', 'zhaoliu@example.com', '', 'Vue.js确实很强大，学习了！', NOW(), '192.168.1.4', NULL, NULL, 1, 0 FROM tb_blog WHERE blog_title = 'Vue.js实战指南' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '钱七', 'qianqi@example.com', 'https://qianqi.net', '请问有Vue3的教程吗？', NOW(), '192.168.1.5', NULL, NULL, 0, 0 FROM tb_blog WHERE blog_title = 'Vue.js实战指南' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '孙八', 'sunba@example.com', '', '索引优化这部分讲得很好，收藏了！', NOW(), '192.168.1.6', NULL, NULL, 1, 0 FROM tb_blog WHERE blog_title = 'MySQL性能优化' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '周九', 'zhoujiu@example.com', 'https://zhoujiu.com', '请问慢查询日志怎么开启？', NOW(), '192.168.1.7', '在my.cnf中配置slow_query_log=1', NOW(), 1, 0 FROM tb_blog WHERE blog_title = 'MySQL性能优化' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '吴十', 'wushi@example.com', '', '生活随笔很有感触', NOW(), '192.168.1.8', NULL, NULL, 1, 0 FROM tb_blog WHERE blog_title = '生活随笔' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '郑十一', 'zheng11@example.com', 'https://zheng11.com', '这本书我也看过，确实不错', NOW(), '192.168.1.9', NULL, NULL, 1, 0 FROM tb_blog WHERE blog_title = '读书笔记' LIMIT 1;

INSERT IGNORE INTO tb_blog_comment (blog_id, commentator, email, website_url, comment_body, comment_create_time, commentator_ip, reply_body, reply_create_time, comment_status, is_deleted)
SELECT blog_id, '王十二', 'wang12@example.com', '', '请问还有其他推荐的书吗？', NOW(), '192.168.1.10', NULL, NULL, 0, 0 FROM tb_blog WHERE blog_title = '读书笔记' LIMIT 1;
