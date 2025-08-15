package com.gowtham.srv;

import java.io.IOException;
import java.util.HashSet;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.gowtham.service.ProductService;
import com.gowtham.service.impl.ProductServiceImpl;

@WebServlet("/LikeProduct")
public class LikeProduct extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String prodId = request.getParameter("pid");

        // Prevent multiple likes: Track liked products in session
        @SuppressWarnings("unchecked")
        Set<String> likedProducts = (Set<String>) session.getAttribute("likedProducts");
        if (likedProducts == null) {
            likedProducts = new HashSet<>();
            session.setAttribute("likedProducts", likedProducts);
        }

        if (!likedProducts.contains(prodId)) {
            ProductService service = new ProductServiceImpl();
            service.incrementLikeAndUpdatePrice(prodId);
            likedProducts.add(prodId);
        }

        // Redirect back to product details
        response.sendRedirect("productDetails.jsp?pid=" + prodId);
    }
}