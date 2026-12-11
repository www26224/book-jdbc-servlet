package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.dao.BookDAO;
import com.bean.Book;

import java.io.IOException;

@WebServlet("/bookServlet")
public class BookServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        BookDAO bookDAO = new BookDAO();
        Book book = new Book();
        request.setCharacterEncoding("UTF-8");

        String msg="";
        boolean result=false;
        int id=0;
        String action=request.getParameter("action");
        if(request.getParameter("id")!=null){
            id=Integer.parseInt(request.getParameter("id"));
        }

        if(action.equals("add")||action.equals("update")){
            book.setBookname(request.getParameter("bookname"));
            book.setAuthor(request.getParameter("author"));
            book.setPress(request.getParameter("press"));
            book.setPubdate(request.getParameter("pubdate"));
            book.setPrice(Float.parseFloat(request.getParameter("price")));
            book.setIsbn(request.getParameter("isbn"));
        }


        if(action.equals("add")){
            result=bookDAO.add(book);
            if(result==true)
                msg="图书添加成功！";
            else
                msg="图书添加失败！";
            request.getSession().setAttribute("msg", msg);
            response.sendRedirect("result.jsp");
            return;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request,response);
    }
}
