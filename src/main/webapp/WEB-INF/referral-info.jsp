<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Referral Program</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/styles.css"> <!-- Link your CSS dynamically -->
</head>
<body>
    <section class="referral-info container mt-4">
        <h1>Referral Program</h1>
        <p>Welcome to our referral program! Here's how you can earn rewards:</p>
        <ul>
            <li>Refer your friends using your unique referral link.</li>
            <li>Earn points for every successful referral.</li>
            <li>Redeem your points for exciting rewards!</li>
        </ul>

        <h3>Refer via:</h3>
        <div class="social-buttons">
            <!-- Dynamically replace [YourWebsiteLink] with your referral program page link -->
            <a href="https://wa.me/?text=Join%20our%20referral%20program%20here:%20<%= request.getScheme() %>://<%= request.getServerName() %>:<%= request.getServerPort() %><%= request.getContextPath() %>/referral" 
               target="_blank" 
               class="btn btn-success">WhatsApp</a>
               
            <a href="https://www.instagram.com" 
               target="_blank" 
               class="btn btn-primary">Instagram</a>
               
            <a href="mailto:?subject=Join%20our%20Referral%20Program&body=Sign%20up%20here:%20<%= request.getScheme() %>://<%= request.getServerName() %>:<%= request.getServerPort() %><%= request.getContextPath() %>/referral" 
               target="_blank" 
               class="btn btn-warning">Gmail</a>
               
            <a href="https://www.facebook.com/sharer/sharer.php?u=<%= request.getScheme() %>://<%= request.getServerName() %>:<%= request.getServerPort() %><%= request.getContextPath() %>/referral" 
               target="_blank" 
               class="btn btn-info">Facebook</a>
        </div>
    </section>
</body>
</html>
