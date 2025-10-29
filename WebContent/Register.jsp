<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<html>
<head>
<title>User Registration</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
	integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
	crossorigin="anonymous">
</head>
<body>

	<header>
		<nav class="navbar navbar-expand-md navbar-dark"
			style="background-color: grey">
			<div class="navbar-brand">
				<a href="Login.jsp" class="navbar-brand"> Online Product
					Maintenance </a>
			</div>

		</nav>
	</header>
	<br>
	<div class="container col-md-5">
		<div class="card">
			<div class="card-body">

				<caption>
					<h2>Register</h2>
				</caption>
				<form action="registerNewUser" method="post">
					<fieldset class="form-group">
						<label>User Name</label> <input type="text" class="form-control"
							name="name" required="required">
					</fieldset>
					<fieldset class="form-group">
						<label>Email</label> <input type="text" class="form-control"
							name="email" required="required">
					</fieldset>
					<fieldset class="form-group">
						<label>Password</label> <input type="password"
							class="form-control" name="pwd" required="required">
					</fieldset>
					<fieldset class="form-group">
						<label>Department:</label> <input type="text" class="form-control"
							name="dept" required="required">
					</fieldset>
					<fieldset class="form-group">
						<label>Mob.no:</label> <input type="text" class="form-control"
							name="phno" required="required">
					</fieldset>

					<button type="submit" class="btn btn-success">Register</button>
				</form>
			</div>
		</div>

	</div>
</body>
</html>