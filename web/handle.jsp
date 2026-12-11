<%@ page language="java" contentType="text/html; charset = UTF-8" pageEncoding="UTF-8" import="com.dao.*, com.bean.*" %>
<jsp:useBean id="bookDAO" class="com.dao.BookDAO"></jsp:useBean>
<jsp:useBean id="book" class="com.bean.Book"></jsp:useBean>
<jsp:setProperty property="*" name="book"/>

<%
    String msg="";
    boolean result=false;
    int id=0;
    String action=request.getParameter("action");
    if(request.getParameter("id")!=null){
        id=Integer.parseInt(request.getParameter("id"));
    }
    
    if(action.equals("add")){
        result=bookDAO.add(book);
        if(result==true)
            msg="图书添加成功！";
        else
            msg="图书添加失败！";
        session.setAttribute("msg", msg);
        response.sendRedirect("result.jsp");
        return;
    } else if (action.equals("selectbyid")) {       //查询需要修改的书id
        book = bookDAO.getById(id);
        request.setAttribute("book", book);
        request.getRequestDispatcher("edit.jsp").forward(request,response);

    } else if(action.equals("update")){             //修改
        result = bookDAO.updateBook(book);
        if(result==true)
            msg="图书修改成功！";
        else
            msg="图书修改失败！";
        session.setAttribute("msg", msg);
        response.sendRedirect("result.jsp");
    } else if(action.equals("delete")){
        result=bookDAO.delete(id);                  //删除
        if(result==true)
            msg="图书删除成功！";
        else
            msg="图书删除失败！";
        session.setAttribute("msg", msg);
        response.sendRedirect("result.jsp");
        return;
    } else if (action.equals("viewbyid")) {     //查看记录详情
        book = bookDAO.getById(id);
        request.setAttribute("book", book);
        request.getRequestDispatcher("viewBook.jsp").forward(request,response);
    }
%>
