package com.site.blog.my.core.entity.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.site.blog.my.core.entity.BlogComment;

import java.util.Date;

public class CommentWithBlogDTO extends BlogComment {
    private String blogTitle;

    public CommentWithBlogDTO(BlogComment blogComment, String blogTitle) {
        super();
        this.setCommentId(blogComment.getCommentId());
        this.setBlogId(blogComment.getBlogId());
        this.setCommentator(blogComment.getCommentator());
        this.setEmail(blogComment.getEmail());
        this.setWebsiteUrl(blogComment.getWebsiteUrl());
        this.setCommentBody(blogComment.getCommentBody());
        this.setCommentCreateTime(blogComment.getCommentCreateTime());
        this.setCommentatorIp(blogComment.getCommentatorIp());
        this.setReplyBody(blogComment.getReplyBody());
        this.setReplyCreateTime(blogComment.getReplyCreateTime());
        this.setCommentStatus(blogComment.getCommentStatus());
        this.setIsDeleted(blogComment.getIsDeleted());
        this.blogTitle = blogTitle;
    }

    public String getBlogTitle() {
        return blogTitle;
    }

    public void setBlogTitle(String blogTitle) {
        this.blogTitle = blogTitle;
    }
}