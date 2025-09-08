<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    // Clear the cart by setting it to null
    session.setAttribute("cart", null);
    
    // Redirect back to the cart page
    response.sendRedirect("cart.jsp");
%>
