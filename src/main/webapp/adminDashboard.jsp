<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, javax.sql.DataSource" %>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <div class="dashboard-container">
        <h1>Welcome to the Admin Dashboard</h1>

        <!-- Form to create a new card -->

        <!-- Display the card list -->
       <h2>Create Card</h2>
<form action="addCards.jsp" method="post">
    <input type="hidden" name="action" value="create">
    <input type="text" name="cardTitle" placeholder="Card Title" required>
    <textarea name="cardDescription" placeholder="Card Description" required></textarea>
    <input type="number" step="0.01" name="cardPrice" placeholder="Card Price" required>
    <button type="submit">Create Card</button>
</form>
       
       
       <%
    String cardTitle = request.getParameter("cardTitle");
    String cardDescription = request.getParameter("cardDescription");
    String cardPrice = request.getParameter("cardPrice");
%>

<p>Card Title: <%= cardTitle %></p>
<p>Card Description: <%= cardDescription %></p>
<p>Card Price: <%= cardPrice %></p>
       
       
    </div>
</body>
</html>
