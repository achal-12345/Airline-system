<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>

<%
    // Get payment status
    String paymentStatus = request.getParameter("paymentStatus");

    // Retrieve the cart details (you might already have this in the session)
    String customerName = (String) session.getAttribute("customerName");
    double finalPrice = session.getAttribute("discountedPrice") != null
                        ? (double) session.getAttribute("discountedPrice")
                        : 0.0;

    // Retrieve or initialize the orders list
    List<Map<String, Object>> orders = (List<Map<String, Object>>) session.getAttribute("orders");
    if (orders == null) {
        orders = new ArrayList<>();
    }

    // Add the order details to the orders list
    Map<String, Object> order = new HashMap<>();
    order.put("customerName", customerName);
    order.put("finalPrice", finalPrice);
    order.put("status", paymentStatus.equals("success") ? "Success" : "Failed");
    order.put("date", new java.util.Date()); // Add timestamp for reference

    orders.add(order);
    session.setAttribute("orders", orders);

    // Redirect back to index.jsp
    response.sendRedirect("index.jsp");
%>
