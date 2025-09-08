<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Random" %>
<%
    // Generate a random discount between 1% and 100%
    Random random = new Random();
    int randomOffer = random.nextInt(100) + 1; // Generates a number between 1 and 100

    // Get the price from the request parameters
    String price = request.getParameter("price") != null ? request.getParameter("price") : "0";
    String productName = request.getParameter("name") != null ? request.getParameter("name") : "Product Name";
    String productDescription = request.getParameter("description") != null ? request.getParameter("description") : "Product Description";

    // Set the product price in session
    session.setAttribute("productPrice", price);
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
        .payment-info {
            display: none;
            margin-top: 20px;
            background-color: #f9f9f9;
            padding: 10px;
            border-radius: 5px;
        }
        .payment-info.active {
            display: block;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="text-center mb-4">Payment Details</h2>
        <div class="card">
            <!-- Display dynamic values from the request -->
            <h4 class="mb-3"><%= productName %></h4>
            <p><%= productDescription %></p>
            <p class="fw-bold text-success">Rent: ₹<%= price %> per month</p>
            <p class="fw-bold text-danger">Special Offer: <%= randomOffer %>% OFF</p>
            
            <!-- Rent Form -->
            <form action="PhonePe.jsp" method="post">
                <input type="hidden" name="productName" value="<%= productName %>">
                <input type="hidden" name="productPrice" value="<%= price %>">
                <input type="hidden" name="randomOffer" value="<%= randomOffer %>">
                
                <!-- Customer Details -->
                <div class="mb-3">
                    <label for="customerName" class="form-label">Your Name</label>
                    <input type="text" class="form-control" id="customerName" name="customerName" required>
                </div>
                <div class="mb-3">
                    <label for="phoneNumber" class="form-label">Phone Number</label>
                    <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber" required>
                </div>
                <div class="mb-3">
                    <label for="location" class="form-label">Location</label>
                    <input type="text" class="form-control" id="location" name="location" required>
                </div>
                <div class="mb-3">
                    <label for="pincode" class="form-label">Pincode</label>
                    <input type="text" class="form-control" id="pincode" name="pincode" required>
                </div>
                
                <!-- Coupon Code -->
                <div class="mb-3">
                    <label for="couponCode" class="form-label">Coupon Code</label>
                    <input type="text" class="form-control" id="couponCode" name="couponCode" placeholder="Enter 'abc' for 10% extra off">
                </div>
                
                <!-- Payment Method Selection -->
                <div class="mb-3">
                    <label for="paymentMethod" class="form-label">Payment Method</label>
                    <select class="form-control" id="paymentMethod" name="paymentMethod" required onchange="showPaymentDetails()">
                        <option value="credit">Credit Card</option>
                        <option value="debit">Debit Card</option>
                        <option value="netbanking">Net Banking</option>
                        <option value="upi">UPI</option>
                    </select>
                </div>

                <!-- Payment Method Details (Conditional Content based on selected method) -->
                <div id="paymentDetails" class="payment-info">
                    <div id="creditDetails" class="payment-method-details">
                        <h5>Credit Card Details</h5>
                        <label for="cardNumber" class="form-label">Card Number</label>
                        <input type="text" class="form-control" id="cardNumber" name="cardNumber">
                        <label for="expiryDate" class="form-label">Expiry Date</label>
                        <input type="text" class="form-control" id="expiryDate" name="expiryDate">
                        <label for="cvv" class="form-label">CVV</label>
                        <input type="text" class="form-control" id="cvv" name="cvv">
                    </div>
                    <div id="upiDetails" class="payment-method-details">
                        <h5>UPI Payment</h5>
                        <label for="upiId" class="form-label">UPI ID</label>
                        <input type="text" class="form-control" id="upiId" name="upiId">
                    </div>
                    <div id="netbankingDetails" class="payment-method-details">
                        <h5>Net Banking</h5>
                        <label for="bankName" class="form-label">Bank Name</label>
                        <input type="text" class="form-control" id="bankName" name="bankName">
                    </div>
                </div>
                
                <!-- Submit Button -->
                <button type="submit" class="btn btn-primary">Proceed to Pay</button>
            </form>
        </div>
    </div>  

    <script>
        function showPaymentDetails() {
            var paymentMethod = document.getElementById('paymentMethod').value;
            var allPaymentDetails = document.querySelectorAll('.payment-method-details');
            allPaymentDetails.forEach(function(detail) {
                detail.style.display = 'none';
            });

            if (paymentMethod === 'credit') {
                document.getElementById('creditDetails').style.display = 'block';
            } else if (paymentMethod === 'debit') {
                document.getElementById('creditDetails').style.display = 'block';
            } else if (paymentMethod === 'netbanking') {
                document.getElementById('netbankingDetails').style.display = 'block';
            } else if (paymentMethod === 'upi') {
                document.getElementById('upiDetails').style.display = 'block';
            }
        }
    </script>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
