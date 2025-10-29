<%@page import="org.apache.jasper.tagplugins.jstl.core.Catch"%>
<%@page import="com.mysql.cj.protocol.Resultset"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import=" java.util.* "%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">

<head>
<!-- Required meta tags -->
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">

<!-- Bootstrap CSS -->
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
	integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
	crossorigin="anonymous">

<%
response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate");
response.setHeader("Pragma", "no-cache");
response.addDateHeader("Expires", 0);
if (session.getAttribute("myadmin") == null)
	response.sendRedirect("Login.jsp");
%>
</head>
<body>
	<header> <nav class="navbar navbar-expand-md navbar-dark"
		style="background-color: grey">
	<div>
		<a href="WelcomeAdmin.jsp" class="navbar-brand"> Online Product
			Maintenance </a>
	</div>

	<ul class="navbar-nav">
		<li><a href="<%=request.getContextPath()%>/list" class="nav-link">Products</a></li>
	</ul>
	<ul class="navbar-nav">
		<li><a href="<%=request.getContextPath()%>/showUsers"
			class="nav-link">Users</a></li>
	</ul>
	<ul class="navbar-nav ">
		<li><a href="Logout.jsp" class="nav-link">Logout</a></li>
	</ul>

	</nav> </header>
	<%@ page import="java.sql.*"%>
	<%@ page import="java.sql.SQLException"%>
	<%@ page import="java.sql.ResultSet"%>
	<%@ page import="java.io.IOException"%>
	<%@ page import="java.io.*"%>
	<%@ page import="com.connection.DBAdapter"%>
	<%@ page import="com.dao.AdminDAO"%>
	<%!DBAdapter adapter;
	AdminDAO adminDAO;
	String name;
	int aid;
	Connection conn;
	PreparedStatement pst, pst2;

	public void jspInit() {
		adminDAO = new AdminDAO();

	}%>
	<%
	name = (String) request.getSession(false).getAttribute("myadmin");
	aid = adminDAO.getAdminId(name);
	String QUERY2 = "select uname,maintenance.pid,Product_name,report from maintenance,product,user where maintenance.uid=user.uid and maintenance.pid=product.Product_id and aid is NULL";
	String QUERY = "select uname,maintenance.pid,Product_name,report from maintenance,product,user where maintenance.uid=user.uid and maintenance.pid=product.Product_id and aid=? and prod_fix is NULL";
	try {
		conn = new DBAdapter().getConnet();
		pst = conn.prepareStatement(QUERY);
		pst2 = conn.prepareStatement(QUERY2);
		pst.setInt(1, aid);
		ResultSet rs = pst.executeQuery();
		ResultSet rs2 = pst2.executeQuery();
	%>
	<div class="row">
		<div class="container col-md-5">
			<div class="card">
				<div class="card-body">
					<h3 class="text-center">Products in Maintenance</h3>

					<br>
					<table class="table table-bordered">
						<thead>
							<tr>
								<th>User Name</th>
								<th>Product ID</th>
								<th>Product Name</th>
								<th>ISSUE</th>
								<th>Action</th>
							</tr>
						</thead>
						<tbody>

							<%
							while (rs.next()) {
							%>
							<tr>
								<td><%=rs.getString(1)%></td>
								<td><%=rs.getString(2)%></td>
								<td><%=rs.getString(3)%></td>
								<td><%=rs.getString(4)%></td>
								<td><a href="MaintenanaceDone?prodid=<%=rs.getString(2)%>">Done</a></td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>

				</div>
			</div>
		</div>
		<div class="container col-md-5">
			<div class="card">
				<div class="card-body">
					<h3 class="text-center">Notifications</h3>
					<hr>

					<table class="table table-bordered">
						<thead>
							<tr>
								<th>User Name</th>
								<th>Product ID</th>
								<th>Product Name</th>
								<th>ISSUE</th>
								<th>Action</th>
							</tr>
						</thead>
						<tbody>
							<%
							while (rs2.next()) {
							%>
							<tr>
								<td><%=rs2.getString(1)%></td>
								<td><%=rs2.getString(2)%></td>
								<td><%=rs2.getString(3)%></td>
								<td><%=rs2.getString(4)%></td>
								<td><a
									href="selectformaintenance?pid=<%=rs2.getString(2)%>">Select</a></td>
							</tr>
							<%
							}
							%>
						</tbody>

					</table>
					<%
					} catch (SQLException e) {
					e.printStackTrace();
					}
					conn.close();
					%>
				</div>
			</div>
		</div>

	</div>
</body>
</html>
