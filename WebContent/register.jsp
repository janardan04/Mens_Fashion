<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Register</title>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body style="background-color: #e6f9f7;">

	<%@ include file="header.jsp"%>
	<%@ include file="loader.html"%>

	<br><br><br><br><br><br><br>

	<%
	String message = request.getParameter("message");
	%>

	<div class="container">
		<div class="row" style="margin-bottom: 120px;">
			<form action="./RegisterSrv" method="post"
				class="col-md-6 col-md-offset-3"
				style="border: none; border-radius: 10px; background-color: #f2fffc; padding: 25px 30px; box-shadow: 0 5px 25px rgba(0, 179, 173, 0.2);">
				
				<div class="text-center" style="margin-bottom: 20px;">
					<h2 style="color: #007a77; font-weight: bold;">Register</h2>
					<% if (message != null) { %>
					<p style="color: #d9534f; font-weight: bold;"><%= message %></p>
					<% } %>
				</div>

				<div class="row">
					<div class="col-md-6 form-group">
						<label for="username" style="color: #004d4a;">Name</label>
						<input type="text" name="username" class="form-control" id="username" required>
					</div>
					<div class="col-md-6 form-group">
						<label for="email" style="color: #004d4a;">Email</label>
						<input type="email" name="email" class="form-control" id="email" required>
					</div>
				</div>

				<div class="form-group">
					<label for="address" style="color: #004d4a;">Address</label>
					<textarea name="address" class="form-control" id="address" required></textarea>
				</div>

				<div class="row">
					<div class="col-md-6 form-group">
						<label for="mobile" style="color: #004d4a;">Mobile</label>
						<input type="number" name="mobile" class="form-control" id="mobile" required>
					</div>
					<div class="col-md-6 form-group">
						<label for="pincode" style="color: #004d4a;">Pin Code</label>
						<input type="number" name="pincode" class="form-control" id="pincode" required>
					</div>
				</div>

				<div class="row">
					<div class="col-md-6 form-group">
						<label for="password" style="color: #004d4a;">Password</label>
						<input type="password" name="password" class="form-control" id="password" required>
					</div>
					<div class="col-md-6 form-group">
						<label for="confirmPassword" style="color: #004d4a;">Confirm Password</label>
						<input type="password" name="confirmPassword" class="form-control" id="confirmPassword" required>
					</div>
				</div>

				<div class="row text-center" style="margin-top: 10px;">
					<div class="col-md-6">
						<button type="reset" class="btn btn-danger btn-block">Reset</button>
					</div>
					<div class="col-md-6">
						<button type="submit" class="btn btn-block"
							style="background-color: #00b3ad; color: white; font-weight: bold; border: none; border-radius: 4px;">
							Register
						</button>
					</div>
				</div>
			</form>
		</div>
	</div>

	<%@ include file="footer.html"%>
</body>
</html>
