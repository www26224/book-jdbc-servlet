<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="com.dao.*,com.bean.*"%>
<%
request.setCharacterEncoding("utf-8");
%>
<jsp:useBean id="usersDAO" class="com.dao.UsersDAO"></jsp:useBean>
<jsp:useBean id="users" class="com.bean.Users"></jsp:useBean>
<jsp:setProperty property="*" name="users" />
<%
boolean result = false;
int id = 0;
String action = request.getParameter("action");
if (request.getParameter("id") != null)
	id = Integer.parseInt(request.getParameter("id"));
if (action.equals("delete")) {
	
	return;
} else if (action.equals("selectbyid")) {
	
} else if (action.equals("add")) {
	
	return;
} else if (action.equals("update")) {
	
} else if (action.equals("login")) {
//登录功能的控制层代码
	String username = users.getUsername();
	String pwd = users.getPwd();
	result = usersDAO.login(users);

	if (result){
		session.setAttribute("username",username);
		request.getRequestDispatcher("main.jsp").forward(request,response);
	}else {
		request.getRequestDispatcher("login.jsp").forward(request,response);
	}
}
%>
