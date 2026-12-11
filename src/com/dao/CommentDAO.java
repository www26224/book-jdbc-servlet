package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.*;
import com.bean.Book;
import com.bean.Comment;
import com.util.DB;

public class CommentDAO {
    private String sql = "";
    private PreparedStatement pstmt;
    private ResultSet rs;
    private Comment comment;
    private Connection conn = null;
    private ArrayList<Comment> comments = new ArrayList<Comment>();
    public CommentDAO() {
        // TODO Auto-generated constructor stub
    }

    private Connection getConn() {
        try {
            if ((conn == null) || conn.isClosed()) {
                DB db = new DB();
                conn = db.getConn();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return conn;
    }

    //评论的插入功能。
    public boolean add(Comment comment){
        sql = "insert into comment(username,bookid,comment,ip,commenttime) values(?,?,?,?,?)";
        int result = 0;
        try{
            Date date = new Date();
            String commenttime = date.toLocaleString();

            pstmt = getConn().prepareStatement(sql);
            pstmt.setString(1, comment.getUsername());
            pstmt.setInt(2, comment.getBookid());
            pstmt.setString(3, comment.getComment());
            pstmt.setString(4, comment.getIp());
            pstmt.setString(5, commenttime);

            result = pstmt.executeUpdate();
        }catch (SQLException e){
            e.printStackTrace();
        }finally {

        }
        if (result > 0)
            return true;
        else
            return false;
    }

}