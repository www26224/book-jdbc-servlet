<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<html>
  <head>
    <title>用户登录</title>
  </head>
  <body>
    <FORM METHOD=POST ACTION="usershandle.jsp?action=login"> 
    <table border="1"> 
      <tr><td> 登录名： </td><td><INPUT TYPE="text" NAME="username"></td></tr> 
      <tr><td> 密&nbsp;&nbsp;码： </td><td><INPUT TYPE="password" NAME="pwd"></td></tr> 
      <tr><td colspan=2>  <INPUT TYPE="submit" value=" 登录 ">   <INPUT TYPE="reset" value=" 清空 "> </td></tr> 
    </table> 
   </FORM> 
  </body>
</html>
