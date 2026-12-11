<%--
  Created by IntelliJ IDEA.
  User: 26224
  Date: 2026/11/19
  Time: 9:45
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.*,com.bean.*" %>
<%@ page import="com.common.OnlineCounter" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html"; charset="UTF-8">
    <title>图书管理系统主页</title>
    <script type="text/javascript">
        <%--删除--%>
        function deleteBook(id){
            if(confirm("你确定要删除该记录？")==true)
                window.location = "handle.jsp?action=delete&id="+id;
        }
    </script>
</head>
<body>
    <jsp:useBean id="bookDAO" class="com.dao.BookDAO"></jsp:useBean>
    <%
        request.setCharacterEncoding("utf-8");
//        模糊查询控制层
        String keyword = request.getParameter("keyword");
        request.setAttribute("keyword",keyword);
        ArrayList<Book> books = bookDAO.getByName(keyword);
        request.setAttribute("books",books);
    %>
    当前在线人数：<%=OnlineCounter.getOnline()%>
<%--    模糊查询程序入口--%>
    <form action="main.jsp" method="post">
        <input type="text" name="keyword" size="40" value="${requestScope.keyword}" placeholder="请输入书名关键字">
        <input type="submit" value="搜索"&nbsp;&nbsp;&nbsp;&nbsp;>
        <a href="addBook.jsp">添加图书</a>
    </form>
    <br>


    <%--    模糊查询程序出口-视图层--%>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>书名</th>
            <th>作者</th>
            <th>出版社</th>
            <th>出版时间</th>
            <th>价格（元）</th>
            <th>ISBN号</th>
            <th colspan="2">操作</th>
        </tr>
        <c:forEach items = "${books}" var = "book">
            <tr>
                <td>${book.id}</td>
                <%--图书名称--%>
                <td><a href="handle.jsp?action=viewbyid&id=${book.id}">${book.bookname}</a></td>
                <td>${book.author}</td>
                <td>${book.press}</td>
                <td>${book.pubdate}</td>
                <td>${book.price}</td>
                <td>${book.isbn}</td>
                <%--修改--%>
                <td><a href="handle.jsp?action=selectbyid&id=${book.id}">修改</a></td>
                <%--删除--%>
                <td><a href="javascript:void(0);" onclick="deleteBook(${book.id})">删除</a></td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
