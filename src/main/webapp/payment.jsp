<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Random" %>
<%
    // Generate a random discount between 1% and 30%
    Random random = new Random();
    int randomOffer = random.nextInt(30) + 1; // Generates a number between 1 and 30

    // Get the original price from the request
    String priceParam = request.getParameter("price") != null ? request.getParameter("price") : "0";
    double originalPrice = Double.parseDouble(priceParam);

    // Calculate the discounted price
    double discountedPrice = originalPrice - (originalPrice * randomOffer / 100.0);

    // Get the coupon code from the request
    String couponCode = request.getParameter("couponCode") != null ? request.getParameter("couponCode") : "";

    // Apply additional coupon code discount
    if ("abc".equalsIgnoreCase(couponCode)) {
        discountedPrice = discountedPrice - (discountedPrice * 10 / 100.0);
    }

    // Format prices for display
    java.text.DecimalFormat df = new java.text.DecimalFormat("#.##");
    String formattedDiscountedPrice = df.format(discountedPrice);

    // Save the discounted price to session
    session.setAttribute("discountedPrice", discountedPrice);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }
        .container {
            margin-top: 50px;
            max-width: 600px;
        }
        .card {
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }
        .btn-primary {
            width: 100%;
        }
        .payment-option {
            display: flex;
            justify-content: space-around;
            margin-top: 20px;
        }
        .payment-option button {
            width: 30%;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="text-center mb-4">Payment Details</h2>
        <div class="card">
            <h4 class="mb-3"><%= request.getParameter("name") != null ? request.getParameter("name") : "Product Name" %></h4>
            <p><%= request.getParameter("description") != null ? request.getParameter("description") : "Product Description" %></p>
            <p class="fw-bold text-success">Original Price: ₹<%= priceParam %></p>
            <p class="fw-bold text-danger">Special Offer: <%= randomOffer %>% OFF</p>
            <p class="fw-bold text-primary">Discounted Price: ₹<%= formattedDiscountedPrice %></p>

            <!-- Payment Form -->
            <form method="post" action="PhonePe.jsp">
                <!-- Hidden Inputs -->
                <input type="hidden" name="productName" value="<%= request.getParameter("name") %>">
                <input type="hidden" name="productPrice" value="<%= formattedDiscountedPrice %>">
                <input type="hidden" name="randomOffer" value="<%= randomOffer %>">

                <!-- Customer Details -->
                <div class="mb-3">
                    <label for="customerName" class="form-label">Your Name</label>
                    <input type="text" class="form-control" id="customerName" name="customerName" pattern="[A-Za-z ]+" title="Name should only contain letters and spaces" required>
                </div>
                <div class="mb-3">
                    <label for="phoneNumber" class="form-label">Phone Number</label>
                    <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber" pattern="[0-9]{10}" title="Phone number should be 10 digits" required>
                </div>
                <div class="mb-3">
                    <label for="location" class="form-label">Location</label>
                    <input type="text" class="form-control" id="location" name="location" required>
                </div>
                <div class="mb-3">
                    <label for="pincode" class="form-label">Pincode</label>
                    <input type="text" class="form-control" id="pincode" name="pincode" pattern="[0-9]{6}" title="Pincode should be 6 digits" required>
                </div>

                <!-- Coupon Code -->
                <div class="mb-3">
                    <label for="couponCode" class="form-label">Coupon Code</label>
                    <input type="text" class="form-control" id="couponCode" name="couponCode" placeholder="Enter 'abc' for 10% extra off">
                </div>

                <!-- Submit Payment -->
                <button type="submit" class="btn btn-primary mt-3">Proceed to Pay ₹<%= formattedDiscountedPrice %></button>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
