<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="com.gowtham.service.impl.*,com.gowtham.service.*"%>

<!DOCTYPE html>
<html>
<head>
<title>Logout Header</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<style>
/* Shopping cart icon badge styling */
i.fa {
  position: relative;
  color: #007a77;
}

.badge:after {
  content: attr(data-count);
  position: absolute;
  background: #c70039;
  height: 1.4rem;
  width: 1.4rem;
  top: -10px;
  right: -10px;
  text-align: center;
  line-height: 1.4rem;
  font-size: 0.8rem;
  font-weight: bold;
  color: white;
  border-radius: 50%;
  border: 2px solid white;
  font-family: sans-serif;
}
</style>
</head>

<body style="background-color: #E6F9E6;">

<%
String userType = (String) session.getAttribute("usertype");
%>

<% if (userType == null) { %>
<!-- Guest Navbar -->
<nav class="navbar navbar-default navbar-fixed-top" style="background-color: #00b3ad;">
	<div class="container-fluid">
		<div class="navbar-header">
			<button type="button" class="navbar-toggle" data-toggle="collapse"
				data-target="#myNavbar">
				<span class="icon-bar"></span> 
				<span class="icon-bar"></span> 
				<span class="icon-bar"></span>
			</button>
			<a class="navbar-brand" href="index.jsp" style="color: white;">
				<span class="glyphicon glyphicon-home"></span> TrendTribe
			</a>
		</div>
		<div class="collapse navbar-collapse" id="myNavbar">
			<ul class="nav navbar-nav">
				<li class="dropdown">
					<a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color: white;">Category <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="index.jsp?type=T-shirts">T-shirts</a></li>
						<li><a href="index.jsp?type=Shirts">Shirts</a></li>
						<li><a href="index.jsp?type=Jeans">Jeans</a></li>
						<li><a href="index.jsp?type=Hoodies">Hoodies</a></li>
						<li><a href="index.jsp?type=Jackets">Jackets</a></li>
						<li><a href="index.jsp?type=Blazers">Blazers</a></li>
					</ul>
				</li>
				<li><a href="index.jsp" style="color: white;">New Arrivals</a></li>
			</ul>

			<form class="navbar-form navbar-left" action="index.jsp" method="get">
				<div class="form-group">
					<input type="text" class="form-control" name="search" placeholder="Search Items" required>
				</div>
				<button type="submit" class="btn btn-default">Search</button>
			</form>

			<ul class="nav navbar-nav navbar-right">
				<li><a href="login.jsp" style="color: white;">Login</a></li>
				<li><a href="register.jsp" style="color: white;">Register</a></li>
			</ul>
		</div>
	</div>
</nav>

<% } else if ("customer".equalsIgnoreCase(userType)) {
	int notf = new CartServiceImpl().getCartCount((String) session.getAttribute("username"));
%>

<!-- Customer Navbar -->
<nav class="navbar navbar-default navbar-fixed-top" style="background-color: #00b3ad;">
	<div class="container-fluid">
		<div class="navbar-header">
			<button type="button" class="navbar-toggle" data-toggle="collapse"
				data-target="#myNavbar">
				<span class="icon-bar"></span> 
				<span class="icon-bar"></span> 
				<span class="icon-bar"></span>
			</button>
			<a class="navbar-brand" href="userHome.jsp" style="color: white;">
				<span class="glyphicon glyphicon-home"></span> TrendTribe
			</a>
		</div>

		<div class="collapse navbar-collapse" id="myNavbar">
			<ul class="nav navbar-nav">
				<li><a href="userHome.jsp" style="color: white;">Products</a></li>
				<li class="dropdown">
					<a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color: white;">Category <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="index.jsp?type=T-shirts">T-shirts</a></li>
						<li><a href="index.jsp?type=Shirts">Shirts</a></li>
						<li><a href="index.jsp?type=Jeans">Jeans</a></li>
						<li><a href="index.jsp?type=Hoodies">Hoodies</a></li>
						<li><a href="index.jsp?type=Jackets">Jackets</a></li>
						<li><a href="index.jsp?type=Blazers">Blazers</a></li>
					</ul>
				</li>
			</ul>

			<form class="navbar-form navbar-left" action="index.jsp" method="get">
				<div class="form-group">
					<input type="text" class="form-control" name="search" placeholder="Search Items" required>
				</div>
				<button type="submit" class="btn btn-default">Search</button>
			</form>

			<ul class="nav navbar-nav navbar-right">
				<% if (notf == 0) { %>
    <li><a href="cartDetails.jsp">Cart</a></li>
<% } else { %>
    <li>
        <a href="cartDetails.jsp" class="cart-link">
            Cart <span class="cart-badge"><%= notf %></span>
        </a>
    </li>
<% } %>


				<li><a href="orderDetails.jsp" style="color: white;">Orders</a></li>
				<li><a href="userProfile.jsp" style="color: white;">Profile</a></li>
				<li><a href="./LogoutSrv" style="color: white;">Logout</a></li>
			</ul>
		</div>
	</div>
</nav>

<% } else { %>
<!-- Admin Navbar -->
<nav class="navbar navbar-default navbar-fixed-top" style="background-color: #00b3ad;">
	<div class="container-fluid">
		<div class="navbar-header">
			<button type="button" class="navbar-toggle" data-toggle="collapse"
				data-target="#myNavbar">
				<span class="icon-bar"></span> 
				<span class="icon-bar"></span> 
				<span class="icon-bar"></span>
			</button>
			<a class="navbar-brand" href="adminViewProduct.jsp" style="color: white;">
				<span class="glyphicon glyphicon-home"></span> TrendTribe
			</a>
		</div>

		<div class="collapse navbar-collapse" id="myNavbar">
			<ul class="nav navbar-nav">
				<li><a href="adminViewProduct.jsp" style="color: white;">Products</a></li>
				<li class="dropdown">
					<a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color: white;">Category <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="index.jsp?type=T-shirts">T-shirts</a></li>
						<li><a href="index.jsp?type=Shirts">Shirts</a></li>
						<li><a href="index.jsp?type=Jeans">Jeans</a></li>
						<li><a href="index.jsp?type=Hoodies">Hoodies</a></li>
						<li><a href="index.jsp?type=Jackets">Jackets</a></li>
						<li><a href="index.jsp?type=Blazers">Blazers</a></li>
					</ul>
				</li>
				<li><a href="adminStock.jsp" style="color: white;">Stock</a></li>
				<li><a href="shippedItems.jsp" style="color: white;">Shipped</a></li>
				<li><a href="unshippedItems.jsp" style="color: white;">Orders</a></li>
				<li class="dropdown">
					<a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color: white;">Update Items <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="addProduct.jsp">Add Product</a></li>
						<li><a href="removeProduct.jsp">Remove Product</a></li>
						<li><a href="updateProductById.jsp">Update Product</a></li>
					</ul>
				</li>
				<li><a href="./LogoutSrv" style="color: white;">Logout</a></li>
			</ul>
		</div>
	</div>
</nav>
<% } %>

</body>
</html>
