<%@ page import="java.util.UUID, java.util.Map, java.util.HashMap, java.util.Calendar, java.text.SimpleDateFormat" %>
<%
    String orderId = request.getParameter("orderId");

    // Retrieve the orderDetails from session using orderId
    Map<String, Object> orderDetails = (Map<String, Object>) session.getAttribute(orderId); // Retrieve order details from the session
    if (orderDetails == null) {
        orderDetails = new HashMap<>(); // Initialize if no order found
    }

    // Retrieve details from the map
    String orderPlacedDate = (String) orderDetails.get("orderPlacedDate");
    String productPrice = (String) orderDetails.get("productPrice");
    String productName = (String) orderDetails.get("productName");
    String paymentMethod = (String) orderDetails.get("paymentMethod");

    // Default values if any fields are missing
    if (orderPlacedDate == null) {
        orderPlacedDate = "2025-01-21"; // Default date if not available
    }
    if (productName == null) {
        productName = "Not available";
    }
    if (paymentMethod == null) {
        paymentMethod = "Not available";
    }

    // Determine the correct price based on the payment method
    if ("Credit Card".equalsIgnoreCase(paymentMethod)) {
        productPrice = "12479.04"; // Example price for Credit Card
    } else if ("Debit Card".equalsIgnoreCase(paymentMethod)) {
        productPrice = "19089.17"; // Example price for Debit Card
    } else {
        productPrice = "Not available"; // Default if payment method is not recognized
    }

    // Use the correct date format for the order placed date
    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    Calendar calendar = Calendar.getInstance();

    try {
        // Parse the order placed date and calculate other dates
        calendar.setTime(dateFormat.parse(orderPlacedDate));

        // Shipped date (2 days after order placed)
        calendar.add(Calendar.DATE, 2);
        String shippedDate = dateFormat.format(calendar.getTime());

        // Out for delivery date (5 days after order placed)
        calendar.add(Calendar.DATE, 3);
        String outForDeliveryDate = dateFormat.format(calendar.getTime());
    %>

        <!DOCTYPE html>
        <html lang="en">
        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Track Order</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>
        <body>
            <div class="container mt-4">
                <h2>Track Your Order</h2>
                <p><strong>Order ID:</strong> <%= orderId %></p>

                <!-- Order Status Section -->
                <div>
                    <h4>Order Status</h4>
                    <ul class="list-group">
                        <li class="list-group-item">
                            <strong>Out for Delivery:</strong> <%= outForDeliveryDate %>
                        </li>
                    </ul>
                </div>

                <!-- Delivery Address Section -->
                <div class="mt-4">
                    <h4>Delivery Address</h4>
                    <p><strong>Name:</strong> Sagar Kailas Susar</p>
                    <p><strong>College:</strong> Wadia College</p>
                    <p><strong>Street:</strong> Bund Garden Road</p>
                    <p><strong>City:</strong> Pune</p>
                    <p><strong>State:</strong> Maharashtra</p>
                </div>

                <!-- Phone Numbers Section -->
                <div class="mt-4">
                    <h4>Phone Numbers</h4>
                    <p><strong>Phone Number 1:</strong> 9322129174</p>
                </div>

                <!-- Send Email Button -->
               
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>
        </html>

    <%
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
