<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
	integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
	crossorigin="anonymous">
</head>
<body>
<%
 session.setAttribute("prodid", request.getParameter("pid"));
%>
	<div class="row">
		<div class="container col-md-5">
			<div class="card">
				<div class="card-header">
					<h3 class="text-center">Information</h3>
				</div>
				<div class="card-body">
					<form action="reportProduct" method="post">
						<fieldset class="form-group">
							<label>Product ID</label> <input type="text" class="form-control"
								value='<%=request.getParameter("pid")%>' disabled>
						</fieldset>
						<fieldset class="form-group">
							<label>Product Name</label> <input type="text"
								class="form-control" value=<%=request.getParameter("pname")%>
								disabled>
						</fieldset>

						<fieldset class="form-group">
							<label>Product Desc</label> <input type="text"
								class="form-control" value=<%=request.getParameter("pdesc")%>
								disabled>
						</fieldset>
						<fieldset class="form-group">
							<label>Maintenance date</label> <input type="text"
								class="form-control" value=<%=request.getParameter("pdate")%>
								disabled>
						</fieldset>
						<fieldset class="form-group">
							<label>Report</label>
							<textarea class="form-control" name="issueInProduct" rows="5"
								required="required">
						</textarea>
						</fieldset>
						<button type="submit" class="btn btn-success">Save</button>
					</form>
				</div>

			</div>
		</div>
	</div>
</body>
</html>