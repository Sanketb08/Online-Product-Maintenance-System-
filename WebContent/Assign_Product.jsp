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
	<ul class="navbar-nav ">
		<li><a href="Logout.jsp"
			class="nav-link">Logout</a></li>
	</ul>

	</nav> </header>
	<div class="row">
		<div class="container col-md-5">
			<div class="card">
				<div class="card-body">
					<h3 class="text-center">Available Products</h3>
					<form class="form-inline my-2 my-lg-0" action="searchUnassProduct"
						method="post">
						<h6>Product Name:</h6>
						<input class="form-control" type="text" name="srch_prod_name">
						<button type="submit" class="btn btn-success">Search</button>

						<br>
						<table class="table table-bordered">
							<thead>
								<tr>
									<th>ID</th>
									<th>Name</th>
									<th>Description</th>
									<th>Date</th>
									<th>Actions</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="uprod" items="${unAssignedList}">

									<tr>
										<td><c:out value="${uprod.id}" /></td>
										<td><c:out value="${uprod.name}" /></td>
										<td><c:out value="${uprod.desc}" /></td>
										<td><c:out value="${uprod.date}" /></td>
										<td><a
											href="AssignProdToUser?userid=<c:out value='${userid}' />&pid=<c:out value='${uprod.id}' />&username=<c:out value='${username}' />">Assign</a></td>


									</tr>
								</c:forEach>

							</tbody>

						</table>
					</form>
				</div>
			</div>
		</div>
		<div class="container col-md-5">
			<div class="card">
				<div class="card-body">
					<h3 class="text-center">User Products</h3>
					<hr>
					<div class="container text-left">
						<h6>
							<c:out value='${userid}' />
							<c:out value='${username}' />
						</h6>
					</div>
					<br>
					<table class="table table-bordered">
						<thead>
							<tr>
								<th>ID</th>
								<th>Name</th>
								<th>Description</th>
								<th>Date</th>
								<th>Actions</th>
							</tr>
						</thead>
						<tbody>

							<c:forEach var="prod" items="${userProdList}">

								<tr>
									<td><c:out value="${prod.id}" /></td>
									<td><c:out value="${prod.name}" /></td>
									<td><c:out value="${prod.desc}" /></td>
									<td><c:out value="${prod.date}" /></td>
									<td><a
										href="deleteUserProduct?userid=<c:out value='${userid}' />&pid=<c:out value='${prod.id}' />&username=<c:out value='${username}' />">Remove</a></td>
								</tr>
							</c:forEach>

						</tbody>

					</table>
				</div>
			</div>
		</div>

	</div>
</body>
</html>
