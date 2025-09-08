<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Send Message</title>
    <script>
        function sendMessage() {
            var phoneNumber = document.getElementById("phoneNumber").value;
            var message = document.getElementById("message").value;

            if (phoneNumber && message) {
                var xhr = new XMLHttpRequest();
                xhr.open("POST", "TwilioServlet", true);
                xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                xhr.onload = function() {
                    if (xhr.status == 200) {
                        alert(xhr.responseText);  // Show success message or error
                    }
                };
                xhr.send("phoneNumber=" + encodeURIComponent(phoneNumber) + "&message=" + encodeURIComponent(message));
            } else {
                alert("Please enter both phone number and message.");
            }
        }
    </script>
</head>
<body>

    <div style="text-align: center; margin-top: 20px;">
        <h3>Send a Mobile Message</h3>
        <form id="sendMessageForm">
            <input type="text" id="phoneNumber" placeholder="Enter Mobile Number" required>
            <textarea id="message" placeholder="Enter Message" required></textarea>
            <button type="button" onclick="sendMessage()" style="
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

</body>
</html>
