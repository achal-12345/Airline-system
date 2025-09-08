<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Card</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body>
    <h2>Create Card</h2>

    <!-- Form for creating a new card -->
    <form id="createCardForm" method="POST">
        <label for="cardTitle">Card Title:</label>
        <input type="text" id="cardTitle" name="cardTitle" required><br><br>

        <label for="cardDescription">Card Description:</label>
        <textarea id="cardDescription" name="cardDescription" required></textarea><br><br>

        <label for="cardPrice">Card Price:</label>
        <input type="number" id="cardPrice" name="cardPrice" step="0.01" required><br><br>

        <button type="submit">Create Card</button>
    </form>

    <p id="responseMessage"></p>

    <h2>All Cards</h2>
    <a href="adminDashboard.jsp">Back to Dashboard</a>

    <!-- Table to display all cards -->
    <table border="1" id="cardsTable">
        <thead>
            <tr>
                <th>Card ID</th>
                <th>Card Title</th>
                <th>Card Description</th>
                <th>Card Price</th>
            </tr>
        </thead>
        <tbody>
            <!-- Rows will be populated dynamically using AJAX -->
        </tbody>
    </table>

    <script>
        // Function to load all cards dynamically
        function loadCards() {
            $.ajax({
                url: 'CardServlet', // Make sure this matches the URL of your CardServlet
                method: 'GET',
                success: function (response) {
                    console.log(response); // Log the response to check the data
                    const tbody = $('#cardsTable tbody');
                    tbody.empty();  // Clear existing rows

                    response.cards.forEach(function (card) {
                        tbody.append(`
                            <tr>
                                <td>${card.id}</td>
                                <td>${card.title}</td>
                                <td>${card.description}</td>
                                <td>₹${card.price}</td>
                            </tr>
                        `);
                    });
                },
                error: function () {
                    $('#cardsTable tbody').html('<tr><td colspan="4">Failed to load cards.</td></tr>');
                }
            });
        }

        // Load cards when the page loads
        $(document).ready(function () {
            loadCards(); // Call loadCards function to fetch data when the page is loaded
        });

        // Submit the form using AJAX
        $('#createCardForm').on('submit', function (e) {
            e.preventDefault(); // Prevent default form submission

            $.ajax({
                url: 'CardServlet',
                method: 'POST',
                data: $(this).serialize(),
                success: function (response) {
                    $('#responseMessage').text(response.message);
                    loadCards(); // Refresh the cards table after submission
                },
                error: function () {
                    $('#responseMessage').text('Failed to add card.');
                }
            });
        });
    </script>
</body>
</html>
