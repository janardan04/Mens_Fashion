<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body style="background-color: #e6f9f7;">
	<%@ include file="loader.html"%>
	<%@ include file="header.jsp"%>

	<br><br><br><br><br><br><br>

	<%
	String message = request.getParameter("message");
	%>

	<div class="container">
		<div class="row" style="margin-bottom: 120px;">
			<form action="./LoginSrv" method="post"
				class="col-md-4 col-md-offset-4 col-sm-8 col-sm-offset-2"
				style="border: none; border-radius: 10px; background-color: white; padding: 25px 30px; box-shadow: 0 5px 25px rgba(0, 179, 173, 0.2);">

				<div class="text-center" style="margin-bottom: 20px;">
					<h2 style="color: #007a77; font-weight: bold;">Login</h2>
					<% if (message != null) { %>
					<p style="color: #d9534f; font-weight: bold;"><%= message %></p>
					<% } %>
				</div>

				<div class="form-group">
					<label for="username" style="color: #004d4a;">Username</label>
					<input type="email" placeholder="Enter your email" name="username" class="form-control" id="username" required>
				</div>

				<div class="form-group">
					<label for="password" style="color: #004d4a;">Password</label>
					<input type="password" placeholder="Enter your password" name="password" class="form-control" id="password" required>
				</div>

				<div class="form-group">
					<label for="userrole" style="color: #004d4a;">Login As</label>
					<select name="usertype" id="userrole" class="form-control" required>
						<option value="customer" selected>CUSTOMER</option>
						<option value="admin">ADMIN</option>
					</select>
				</div>

				<div class="text-center">
					<button type="submit" class="btn btn-block"
						style="background-color: #00b3ad; color: white; font-weight: bold; border-radius: 4px; padding: 10px 0; box-shadow: 2px 2px 7px #007a77;">
						Login
					</button>
				</div>

			</form>
		</div>
	</div>

	<%@ include file="footer.html"%>
</body>
</html>
