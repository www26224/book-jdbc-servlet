<%--
  Created by IntelliJ IDEA.
  User: 26224
  Date: 2026/11/25
  Time: 19:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>修改图书</title>
</head>
<body>
    <h1>修改图书信息</h1>
    <form action="handle.jsp?action=update&id=${book.id}" method="post">
        <input type="hidden" name="id" value="${book.id}">
        书名：<input type="text" name="bookname" value="${book.bookname}" size="50"><br>
        作者：<input type="text" name="author" value="${book.author}"><br>
        出版社：<input type="text" name="press" value="${book.press}"><br>
        出版时间：<input type="text" name="pubdate" value="${book.pubdate}"><br>
        价格：<input type="text" name="price" value="${book.price}"><br>
        ISBN号：<input type="text" name="isbn" value="${book.isbn}"><br>
        <input type="submit" value="提交">
    </form>
</body>
</html>

