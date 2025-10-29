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
if (session.getAttribute("myuser") == null)
	response.sendRedirect("Login.jsp");
%>
</head>
<body>
	<header>
		<nav class="navbar navbar-expand-md navbar-dark"
			style="background-color: grey">
			<div>
				<a href="<%=request.getContextPath()%>/welcomeUser" class="navbar-brand"> Online Product
					Maintenance </a>
			</div>

			
			<ul class="navbar-nav ">
				<li><a href="Logout.jsp"
					class="nav-link">Logout</a></li>
			</ul>

		</nav>
	</header>
	<br>
	<div class="row">
		<div class="container col-md-5">
			<div class="card">
				<div class="card-body">
					<h3 class="text-center">Information</h3>
					<table class="table table-user-information">
						<tbody>
							<c:forEach var="user" items="${UserList}">
								<tr>
									<td><strong> <span
											class="glyphicon glyphicon-asterisk text-primary"></span>
											Identification
									</strong></td>
									<td class="text-primary"><c:out value="${user.id}" /></td>
								</tr>

								<tr>
									<td><strong> <span
											class="glyphicon glyphicon-bookmark text-primary"></span>
											User name
									</strong></td>
									<td class="text-primary"><c:out value="${user.name}" /></td>
								</tr>

								<tr>
									<td><strong> <span
											class="glyphicon glyphicon-briefcase text-primary"></span>
											Department
									</strong></td>
									<td class="text-primary"><c:out value="${user.dept}" /></td>
								</tr>
								<tr>
									<td><strong> <span
											class="glyphicon glyphicon-envelope text-primary"></span>
											Email
									</strong></td>
									<td class="text-primary"><c:out value="${user.email}" /></td>
								</tr>

								<tr>
									<td><strong> <span
											class="glyphicon glyphicon-phone-alt text-primary"></span>
											Mob.no.
									</strong></td>
									<td class="text-primary"><c:out value="${user.mob_no}" /></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>
		</div>
		<div class="container col-md-5">
			<div class="card">
				<div class="card-body">
					<h3 class="text-center">My Products</h3>
					<hr>

					<br>
					<table class="table table-bordered">
						<thead>
							<tr>
								<th>ID</th>
								<th>Name</th>
								<th>Description</th>
								<th>Date</th>
								<th>Report</th>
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
										href="ProductReport.jsp?pid=<c:out value="${prod.id}" />&pname=<c:out value="${prod.name}" /> &pdate=<c:out value="${prod.date}" />&pdesc=<c:out value="${prod.desc}" />">Select</a></td>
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
