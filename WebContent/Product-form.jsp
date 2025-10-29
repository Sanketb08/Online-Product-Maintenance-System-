<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
<title>Online Product Maintenance</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
	integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
	crossorigin="anonymous">
<%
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
	</nav> </header>
	<br>
	<div class="container col-md-5">
		<div class="card">
			<div class="card-body">
				<form action="insert" method="post">

					<caption>
						<h2>
							<c:if test="${user == null}">
            			Add New Product
            		</c:if>
						</h2>
					</caption>

					<fieldset class="form-group">
						<label>Product ID</label> <input type="text"
							value="<c:out value='${prod.id}' />" class="form-control"
							name="id" required="required">
					</fieldset>

					<fieldset class="form-group">
						<label>Product Name</label> <input type="text"
							value="<c:out value='${prod.name}' />" class="form-control"
							name="name" required="required">
					</fieldset>

					<fieldset class="form-group">
						<label>Product Description</label> <input type="text"
							value="<c:out value='${prod.desc}' />" class="form-control"
							name="desc">
					</fieldset>

					<fieldset class="form-group">
						<label>Date of Use</label> <input type="date"
							value="<c:out value='${prod.date}' />" class="form-control"
							name="date">
					</fieldset>

					<button type="submit" class="btn btn-success">Save</button>
				</form>
			</div>
		</div>
	</div>
</body>
</html>