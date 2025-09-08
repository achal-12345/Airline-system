<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.Cookie" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logout</title>
</head>
<body>
    <%
        // Invalidate the session (logout the user)
        if (session != null) {
            session.invalidate(); // Clears session data
        }

        // Clear all cookies (optional, based on your application's needs)
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                cookie.setMaxAge(0); // Marks the cookie for deletion
                cookie.setPath("/"); // Ensures cookie applies to the entire application
                response.addCookie(cookie);
            }
        }
        response.sendRedirect("index.jsp"); // Adjust to your actual login/signup page
       
    %>
</body>
</html>
