<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    // Renaming the variable to avoid any conflicts
    HttpSession userSession = request.getSession(false); 

    if (userSession != null) {
        out.println("Session ID: " + userSession.getId());
        out.println("Admin Name: " + userSession.getAttribute("adminName"));
    } else {
        out.println("No session found.");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .login-container {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }
        h2 {
            margin-bottom: 20px;
            text-align: center;
            color: #333;
        }
        form label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #555;
        }
        form input {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        form button {
            width: 100%;
            padding: 10px;
            background-color: #007BFF;
            color: #fff;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        form button:hover {
            background-color: #0056b3;
        }
        .error-message {
            color: red;
            margin-bottom: 15px;
            text-align: center;
        }
         .btn {
            display: inline-block;
            padding: 10px 20px;
            font-size: 16px;
            color: white;
            background-color: #007BFF;
            text-decoration: none;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

   
    <div class="login-container">
        <h2>Admin Login</h2>
        
        <!-- Display error message if login fails -->
        <% 
            String error = request.getParameter("error");
            if (error != null) {
                if ("empty_fields".equals(error)) {
        %>
                    <p class="error-message">Please fill in all the fields.</p>
        <% 
                } else if ("invalid_credentials".equals(error)) {
        %>
                    <p class="error-message">Invalid name, email, or password. Please try again.</p>
        <% 
                }
            }
        %>
       
        <form action="adminLoginServlet" method="post">
            <input type="text" name="name" placeholder="Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Login</button>
        </form>
        
    </div>
</body>
</html>
