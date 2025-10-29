<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.List"%>
<%@ page import="com.dao.AdminDAO"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
	String name = request.getParameter("adminname");
	String pass = request.getParameter("adminpass");
	if (new AdminDAO().validateAdmin(name, pass)) {
		session.setAttribute("myadmin", name);
		response.sendRedirect("WelcomeAdmin.jsp");
	} else {
		response.sendRedirect("AdminLogin.jsp");
	}
	%>
</body>
</html>
