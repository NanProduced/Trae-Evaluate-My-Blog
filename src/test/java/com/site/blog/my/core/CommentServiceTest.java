package com.site.blog.my.core;

import com.site.blog.my.core.entity.BlogComment;
import com.site.blog.my.core.service.CommentService;
import com.site.blog.my.core.util.PageQueryUtil;
import com.site.blog.my.core.util.PageResult;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.HashMap;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
public class CommentServiceTest {

    @Autowired
    private CommentService commentService;

    @Test
    public void testGetCommentsPage() {
        Map<String, Object> params = new HashMap<>();
        params.put("page", "1");
        params.put("limit", "10");
        PageQueryUtil pageUtil = new PageQueryUtil(params);
        PageResult result = commentService.getCommentsPage(pageUtil);
        
        assertNotNull(result);
        System.out.println("Total comments: " + result.getTotalCount());
        System.out.println("Comment list: " + result.getList());
    }

    @Test
    public void testGetCommentsWithBlogTitle() {
        Map<String, Object> params = new HashMap<>();
        params.put("page", "1");
        params.put("limit", "20");
        PageQueryUtil pageUtil = new PageQueryUtil(params);
        PageResult result = commentService.getCommentsPage(pageUtil);
        
        assertNotNull(result);
        assertFalse(result.getList().isEmpty());
        
        for (Object obj : result.getList()) {
            BlogComment comment = (BlogComment) obj;
            System.out.println("Comment ID: " + comment.getCommentId() + 
                               ", Blog Title: " + comment.getBlogTitle() +
                               ", Email: " + comment.getEmail());
            assertNotNull(comment.getBlogTitle(), "Blog title should not be null");
        }
    }

    @Test
    public void testFilterByKeyword() {
        Map<String, Object> params = new HashMap<>();
        params.put("page", "1");
        params.put("limit", "10");
        params.put("keyword", "Markdown");
        PageQueryUtil pageUtil = new PageQueryUtil(params);
        PageResult result = commentService.getCommentsPage(pageUtil);
        
        assertNotNull(result);
        System.out.println("Filter by keyword 'Markdown' - count: " + result.getTotalCount());
    }

    @Test
    public void testFilterByEmail() {
        Map<String, Object> params = new HashMap<>();
        params.put("page", "1");
        params.put("limit", "10");
        params.put("email", "zhangsan");
        PageQueryUtil pageUtil = new PageQueryUtil(params);
        PageResult result = commentService.getCommentsPage(pageUtil);
        
        assertNotNull(result);
        System.out.println("Filter by email 'zhangsan' - count: " + result.getTotalCount());
    }

    @Test
    public void testFilterByStatus() {
        Map<String, Object> params = new HashMap<>();
        params.put("page", "1");
        params.put("limit", "10");
        params.put("commentStatus", 0);
        PageQueryUtil pageUtil = new PageQueryUtil(params);
        PageResult result = commentService.getCommentsPage(pageUtil);
        
        assertNotNull(result);
        System.out.println("Filter by status 0 - count: " + result.getTotalCount());
    }

    @Test
    public void testFilterByDateRange() {
        Map<String, Object> params = new HashMap<>();
        params.put("page", "1");
        params.put("limit", "10");
        params.put("startDate", "2023-01-01");
        params.put("endDate", "2023-12-31");
        PageQueryUtil pageUtil = new PageQueryUtil(params);
        PageResult result = commentService.getCommentsPage(pageUtil);
        
        assertNotNull(result);
        System.out.println("Filter by date range 2023 - count: " + result.getTotalCount());
    }

    @Test
    public void testCombinedFilters() {
        Map<String, Object> params = new HashMap<>();
        params.put("page", "1");
        params.put("limit", "10");
        params.put("keyword", "博客");
        params.put("commentStatus", 1);
        PageQueryUtil pageUtil = new PageQueryUtil(params);
        PageResult result = commentService.getCommentsPage(pageUtil);
        
        assertNotNull(result);
        System.out.println("Combined filter - count: " + result.getTotalCount());
    }
}
