<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="com.dao.*,com.bean.*"%>
<%
request.setCharacterEncoding("utf-8");
%>
<jsp:useBean id="commentDAO" class="com.dao.CommentDAO"></jsp:useBean>
<jsp:useBean id="comment" class="com.bean.Comment"></jsp:useBean>
<jsp:setProperty property="*" name="comment" />
<%
boolean result = false;
int id = 0;
String msg="";
String action = request.getParameter("action");
if (request.getParameter("id") != null)
	id = Integer.parseInt(request.getParameter("id"));
if (action.equals("delete")) {
	
	return;
} else if (action.equals("selectbyid")) {
	
} else if (action.equals("add")) {		//评论的控制层代码
	result = commentDAO.add(comment);
	if (result == true)
		msg = "评论成功！";
	else
		msg = "评论失败！";

	session.setAttribute("msg",msg);
	response.sendRedirect("result.jsp");
	return;

} else if (action.equals("update")) {
	
} 
%>
