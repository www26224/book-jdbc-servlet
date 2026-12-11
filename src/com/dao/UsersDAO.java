package com.dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.bean.Book;
import com.bean.Users;
import com.util.DB;

public class UsersDAO {
    private String userssql = "";
    private PreparedStatement pstmt;
    private ResultSet usersrs;
    private Connection conn = null;
    Users users=null;
    public UsersDAO() {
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
    //登录功能的逻辑层代码：login()方法的代码。

    public Boolean login(Users users) throws SQLException{
        getConn();
        userssql = "select * from users where username=? and pwd=?";
        try{
            pstmt = conn.prepareStatement(userssql);
            pstmt.setString(1,users.getUsername());
            pstmt.setString(2,users.getPwd());
            usersrs = pstmt.executeQuery();
        }catch (SQLException e){
            e.printStackTrace();
        }

        if (usersrs.next())
            return true;
        else
            return false;

    }

}
