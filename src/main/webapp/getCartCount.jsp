
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="abcdemo.Item" %>
<%@ page import="java.util.ArrayList" %>
<%@ page session="true" %>

<%
    // Retrieve the cart from session
    List<Item> cart = (List<Item>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<>(); // Create an empty cart if it doesn't exist
    }
    out.print(cart.size()); // Only print the size (no HTML!)
%>
