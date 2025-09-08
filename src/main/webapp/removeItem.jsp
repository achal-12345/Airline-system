<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="abcdemo.Item" %>
<%@ page session="true" %>

<%
    // Get the cart from session
    List<Item> cart = (List<Item>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<>();
    }

    // Get the item name from the request
    String itemName = request.getParameter("name");

    // Remove the item from the cart
    if (itemName != null) {
        cart.removeIf(item -> item.getName().equals(itemName));
    }

    // If the cart is empty, we can set it to null or just an empty list
    if (cart.isEmpty()) {
        session.setAttribute("cart", null); // Or session.removeAttribute("cart");
    } else {
        session.setAttribute("cart", cart);
    }

    // Redirect back to the cart page
    response.sendRedirect("cart.jsp");
%>
