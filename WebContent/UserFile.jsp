<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>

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

	<header>
		<nav class="navbar navbar-expand-md navbar-dark"
			style="background-color: grey">
			<div class="navbar-brand">
				<a href="WelcomeAdmin.jsp" class="navbar-brand"> Online Product
					Maintenance </a>
			</div>

		</nav>
	</header>
	<br>

	<div class="row">
		<!-- <div class="alert alert-success" *ngIf='message'>{{message}}</div> -->

		<div class="container">
			<h3 class="text-center">List of Users</h3>
			<hr>
			<br>
			<form class="form-inline my-2 my-lg-0" action="searchUser"
				method="post">
				<input class="form-control" type="text"
					value="<c:out value='${user.name}' />" name="srch_name">
				<button type="submit" class="btn btn-success">Search</button>
			</form>
			<br>
			<table class="table table-bordered">
				<thead>
					<tr>
						<th>ID</th>
						<th>Name</th>
						<th>Email</th>
						<th>Department</th>
						<th>Mob.no</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody>

					<c:forEach var="user" items="${UserList}">

						<tr>
							<td><c:out value="${user.id}" /></td>
							<td><c:out value="${user.name}" /></td>
							<td><c:out value="${user.email}" /></td>
							<td><c:out value="${user.dept}" /></td>
							<td><c:out value="${user.mob_no}" /></td>
							<td><a
								href="selectUser?userid=<c:out value='${user.id}' />&username=<c:out value='${user.name}' />">
									Select</a></td>


						</tr>
					</c:forEach>

				</tbody>

			</table>
		</div>
	</div>
</body>
</html>