<%--
  Created by IntelliJ IDEA.
  User: 26224
  Date: 2026/11/25
  Time: 21:36
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>查看图书</title>
</head>
<body>
    <h1>查看图书信息</h1>
    书名：${book.bookname}<br>
    作者:${book.author}<br>
    出版社:${book.press}<br>
    出版时间:${book.pubdate}<br>
    价格（元）:${book.price}<br>
    ISBN:${book.isbn}<br>

    <%--评论-程序入口-视图层--%>
    <form action="commenthandle.jsp?action=add" method="post">
        <input type="hidden" name="bookid" value="${book.id}"><br>
        <input type="hidden" name="username" value="<%=session.getAttribute("username")%>"><br>
        <input type="hidden" name="ip" value="<%=request.getRemoteAddr()%>"><br>
        <textarea rows="4" cols="50" name="comment"></textarea><br>
        <input type="submit" value="评论">
    </form>
</body>
</html>