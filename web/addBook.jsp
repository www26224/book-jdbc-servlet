<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>添加图书</title>
</head>
<body>
<form action="bookServlet?action=add" method="post">
    书名：<input type="text" name="bookname" required="required"><br>
    作者：<input type="text" name="author"><br>
    出版社：<select name="press">
    <option value="1">清华大学出版社</option>
    <option value="2">厦门大学出版社</option>
    <option value="1">湖南大学出版社</option>
</select><br>
    出版时间：<input type="date" name="pubdate">格式如：2017-10-01<br>
    价格：<input type="text" name="price"><br>
    ISBN号：<input type="text" name="isbn"><br>
    <input type="submit" value="提交">
</form>
</body>
</html>
