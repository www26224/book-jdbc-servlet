package com.bean;

public class Comment {
    private int id;
    private String username;
    private int bookid;
    private String comment;
    private String commenttime;
    private String ip;
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getUsername() {
        return username;
    }
    public void setUsername(String username) {
        this.username = username;
    }
    public String getComment() {
        return comment;
    }
    public int getBookid() {
        return bookid;
    }
    public void setBookid(int bookid) {
        this.bookid = bookid;
    }
    public void setComment(String comment) {
        this.comment = comment;
    }
    public String getIp() {
        return ip;
    }
    public String getCommenttime() {
        return commenttime;
    }
    public void setCommenttime(String commenttime) {
        this.commenttime = commenttime;
    }
    public void setIp(String ip) {
        this.ip = ip;
    }

}
