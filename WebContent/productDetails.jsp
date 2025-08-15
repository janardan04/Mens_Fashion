<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.gowtham.service.impl.*,com.gowtham.service.*,com.gowtham.beans.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Product Details - TrendTribe</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<link rel="stylesheet" href="css/style.css">
<!-- Add if you have productDetails.css -->
<link rel="stylesheet" href="css/productDetails.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body style="background-color: white;">

<%@ include file="loader.html" %>

<%
    String prodId = request.getParameter("pid");
    ProductServiceImpl prodDao = new ProductServiceImpl();
    ProductBean product = prodDao.getProductDetails(prodId);
    if (product == null) {
        response.sendRedirect("userHome.jsp?message=Product not found");
        return;
    }
%>

<jsp:include page="header.jsp" />

<div class="container" style="padding-top: 50px;">
    <div class="product-details-card">
        <div class="row">
            <div class="col-md-6">
                <a href="./ShowImage?pid=<%=product.getProdId()%>">
                    <img class="product-image" src="./ShowImage?pid=<%=product.getProdId()%>" alt="<%=product.getProdName()%>" style="max-height: 400px; object-fit: contain;">
                </a>
            </div>
            <div class="col-md-6">
                <h2><%=product.getProdName()%></h2>
                <p><strong>Price:</strong> Rs <%=product.getProdPrice()%></p>
                <p><strong>Description:</strong> <%=product.getProdInfo()%></p>
                <p><strong>Category:</strong> <%=product.getProdType()%></p>
                <p><strong>Stock:</strong> <%=product.getProdQuantity()%></p>
                <p><strong>Likes:</strong> <%=product.getLikeCount()%></p> <!-- Display likes -->
                <!-- Like form -->
                <form method="post" action="./LikeProduct">
                    <input type="hidden" name="pid" value="<%=product.getProdId()%>">
                    <button type="submit">Like</button>
                </form>
                <!-- Cart form -->
                <form method="post">
                    <%
                    String userName = (String) session.getAttribute("username");
                    int cartQty = new CartServiceImpl().getCartItemCount(userName, product.getProdId());
                    if (cartQty == 0) {
                    %>
                    <button type="submit" formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1">Add to Cart</button>
                    &nbsp;&nbsp;&nbsp;
                    <button type="submit" formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1">Buy Now</button>
                    <% 
                    } else {
                    %>
                    <button type="submit" formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=0">Remove Cart</button>
                    &nbsp;&nbsp;&nbsp;
                    <button type="submit" formaction="cartDetails.jsp">Checkout</button>
                    <% 
                    }
                    %>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.html" %>

</body>
</html>