<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="abcdemo.Item" %>
<%@ page session="true" %>

<%
    // Retrieve the cart from session or create a new one
    List<Item> cart = (List<Item>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<>();
    }

    // Get item parameters from the request
    String itemName = request.getParameter("itemName");
    String itemPriceParam = request.getParameter("itemPrice");

    if (itemName != null && itemPriceParam != null) {
        try {
            int itemPrice = Integer.parseInt(itemPriceParam);
            cart.add(new Item(itemName, itemPrice));
        } catch (NumberFormatException e) {
            out.println("<p style='color:red;'>Invalid price value. Please enter a valid number.</p>");
        }
    }

    // Save the updated cart back to the session
    session.setAttribute("cart", cart);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* Add custom styles for the cart page */
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container-fluid">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="cart.jsp">
                        <i class="fas fa-shopping-cart"></i> Cart (<span id="cart-count">
                            <%= cart.size() %>
                        </span>)
                    </a>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container mt-5">
        <h2>Your Cart</h2>
        <div id="cart-items">
            <%
                if (cart.isEmpty()) {
            %>
                <p>Your cart is empty.</p>
            <% 
                } else {
                    for (Item item : cart) {
            %>
                <div class="row mb-3">
                    <div class="col-md-8">
                       <h5><%= item.getName() %></h5>
<p>Price: ₹<%= item.getPrice() %></p>

                    </div>
                    <div class="col-md-4 text-end">
                        <a href="removeItem.jsp?name=<%= item.getName() %>" class="btn btn-danger">Remove</a>
                    </div>
                </div>
            <%
                    }
                }
            %>
        </div>
        <div class="text-center mt-4">
            <button class="btn btn-primary" onclick="location.href='payment.jsp'">Proceed to Checkout</button>
        </div>
        <div class="text-center mt-4">
            <a href="removeAllItems.jsp" class="btn btn-warning">Remove All</a>
        </div>
    </div>

    <footer>
        <div class="container">
            <p>&copy; 2025 Fitness Products. All Rights Reserved.</p>
        </div>
    </footer>

    <!-- Include FontAwesome for Cart Icon -->
    <script src="https://kit.fontawesome.com/a076d05399.js"></script>
</body>
</html>
