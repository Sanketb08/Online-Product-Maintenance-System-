<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<html>
<head>

<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
	integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
	crossorigin="anonymous">
<style type="text/css">
.inf-content {
	border: 1px solid #DDDDDD;
	-webkit-border-radius: 10px;
	-moz-border-radius: 10px;
	border-radius: 10px;
	box-shadow: 7px 7px 7px rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body>

	<header>
		<nav class="navbar navbar-expand-md navbar-dark"
			style="background-color: grey">
			<div class="navbar-brand">
				<a href="#" class="navbar-brand"> Online Product Maintenance </a>
			</div>

			<ul class="navbar-nav">
				<li><a href="AdminLogin.jsp" class="nav-link">Admin Login</a></li>
			</ul>

		</nav>
	</header>
	<br>
	<div class="container col-md-5">
		<div class="card inf-content">
			<div class="card-body">

				<caption>
					<h2>User Login</h2>
				</caption>
				<form action="UserValidation.jsp" method="post">

					<fieldset class="form-group">
						<label>Name</label> <input type="text" class="form-control"
							name="username" required="required">
					</fieldset>


					<fieldset class="form-group">
						<label>Password</label> <input type="password"
							class="form-control" name="pass" required="required">
					</fieldset>

					<button type="submit" class="btn btn-success">Login</button>
					<br>
					<div class="row mb-4 px-3">
						<h6 class="font-weight-bold" style="padding-top: 10px;">
							Don't have an account? <a href="Register.jsp" class="text-danger ">Register</a>
						</h6>
					</div>
				</form>
			</div>
		</div>
	</div>
</body>
</html>