<%@ page import="java.util.List, java.util.Map, java.util.UUID" %>
<%
    // Simulate session retrieval of orders
    List<Map<String, Object>> orders = (List<Map<String, Object>>) session.getAttribute("orders");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        #chatbox {
            display: none;
            position: fixed;
            bottom: 80px;
            right: 20px;
            width: 300px;
            height: 400px;
            background: white;
            border: 1px solid #ccc;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }
        #chatbox .header {
            background: #007bff;
            color: white;
            padding: 10px;
            text-align: center;
        }
        #chat-content {
            padding: 10px;
            height: 300px;
            overflow-y: auto;
        }
        #chatbox input {
            width: 80%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            margin-right: 5px;
        }
        #chatbox button {
            width: 18%;
            padding: 10px;
            background: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        #chatbox button:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container mt-4">
        <h2>Orders</h2>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Customer Name</th>
                    <th>Price</th>
                    <th>Status</th>
                    <th>Order Date</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                if (orders != null && !orders.isEmpty()) {
                    for (Map<String, Object> order : orders) {
                        Object orderIdObj = order.get("orderId");
                        String orderId = (orderIdObj != null) ? orderIdObj.toString() : "Unknown";

                        Object finalPriceObj = order.get("finalPrice");
                        String finalPrice = (finalPriceObj != null && finalPriceObj instanceof Double)
                                ? String.format("₹%.2f", finalPriceObj)
                                : "Not available";
            %>
                <tr>
                    <td><%= orderId %></td>
                    <td><%= order.get("customerName") != null ? order.get("customerName") : "Guest" %></td>
                    <td><%= finalPrice %></td>
                    <td>
                        <span class="badge <%= "Success".equals(order.get("status")) ? "bg-success" : "bg-danger" %>">
                            <%= order.get("status") != null ? order.get("status") : "Unknown" %>
                        </span>
                    </td>
                    <td><%= order.get("date") != null ? order.get("date") : "Unknown" %></td>
                    <td>
                        <a href="trackOrder.jsp?orderId=<%= orderId %>" class="btn btn-info btn-sm">Track Order</a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="6" class="text-center">No orders found.</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>



<section>
 

    <!-- Mobile Number Section -->
    <div style="text-align: center; margin-top: 20px;">
        <form id="messageForm" action="TwilioServlet" method="POST">
            <label for="mobileInput" style="font-size: 18px; color: #333;">Mobile Number:</label>
            <input 
                type="text" 
                id="mobileInput" 
                name="mobileNumber" 
                style="padding: 5px 10px; font-size: 16px; border: 1px solid #ccc; border-radius: 5px; width: 150px; margin-left: 10px;" 
                placeholder="Enter mobile number"
                required>
        </form>
    </div>

    <!-- Button to trigger message send action -->
    <div style="text-align: center; margin-top: 20px;">
        <form id="messageForm" action="TwilioServlet" method="POST">
            <button 
                id="sendMessageButton" 
                type="submit" 
                style="
                    padding: 10px 20px;
                    background-color: #28a745;
                    color: white;
                    font-size: 16px;
                    font-weight: bold;
                    border: none;
                    border-radius: 5px;
                    cursor: pointer;
                    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                    transition: background-color 0.3s, transform 0.2s;">
                Send Mobile Message
            </button>
        </form>
    </div>
</section>

<script>
    // Function to handle button click event
    function displayNumber() {
        var mobileNumber = document.getElementById('mobileInput').value;
        if (mobileNumber) {
            alert("Sending message to: " + mobileNumber);
        } else {
            alert("Please enter a mobile number.");
        }
    }
</script>



    <!-- Chatbot Section -->
    <div id="chatbot" style="position: fixed; bottom: 20px; right: 20px; z-index: 1000;">
        <i class="fas fa-comment-dots" style="font-size: 50px; color: #007bff; cursor: pointer;" onclick="toggleChat()"></i>
    </div>
    <div id="chatbox">
        <div class="header">Chatbot</div>
        <div id="chat-content">
            <strong>Chatbot:</strong> How can I assist you today?
            <ul>
                <li>1. Get information about a product</li>
                <li>2. Track an order</li>
                <li>3. View order history</li>
            </ul>
        </div>
        <div style="display: flex; align-items: center; padding: 10px;">
            <input type="text" id="chat-input" placeholder="Type a message...">
            <button onclick="sendMessage()">Send</button>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleChat() {
            const chatbox = document.getElementById('chatbox');
            chatbox.style.display = chatbox.style.display === 'none' ? 'block' : 'none';
        }

        function sendMessage() {
            const input = document.getElementById('chat-input');
            const content = document.getElementById('chat-content');
            const userMessage = input.value.trim();

            if (userMessage) {
                content.innerHTML += `<div><strong>You:</strong> ${userMessage}</div>`;
                input.value = '';

                // Chatbot response simulation
                if (userMessage === "2") {
                    content.innerHTML += `<div><strong>Chatbot:</strong> To track your order, please provide your order ID.</div>`;
                } else {
                    content.innerHTML += `<div><strong>Chatbot:</strong> Sorry, I didn't understand that. Please choose an option or rephrase your query.</div>`;
                }
                content.scrollTop = content.scrollHeight; // Scroll to the bottom
            }
        }
    </script>
    <script>
    let currentNumber = 0;

    // Function to increment and display number
    function displayNumber() {
        const inputField = document.getElementById('numberInput');
        let currentNumber = parseInt(inputField.value, 10) || 0;
        currentNumber += 1;
        inputField.value = currentNumber;
    }

    // Function to handle sending mobile message
    function sendMessage() {
        const mobileNumber = document.getElementById('mobileInput').value;
        if (mobileNumber) {
            alert(`Message sent to: ${mobileNumber}`);
        } else {
            alert("Please enter a mobile number.");
        }
    }
</script>
</body>
</html>
