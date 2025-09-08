<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login / Signup</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">Login or Signup</h2>
        
        <!-- Display error message if exists -->
        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-danger">
                <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>
        
        <div class="row">
            <!-- Signup Form -->
            <div class="col-md-12">
                <h4>Signup</h4>
                <form action="SignupServlet1" method="POST">
                    <div class="mb-3">
                        <label for="signupName" class="form-label">Name</label>
                        <input type="text" class="form-control" id="signupName" name="name" required>
                    </div>
                    <div class="mb-3">
                        <label for="signupEmail" class="form-label">Email</label>
                        <input type="email" class="form-control" id="signupEmail" name="email" required>
                        <span id="emailError" style="color: red;"></span>
                    </div>
                    <div class="mb-3">
                        <label for="signupPassword" class="form-label">Password</label>
                        <input type="password" class="form-control" id="signupPassword" name="password" required>
                    </div>
                    <button type="submit" class="btn btn-success">Signup</button>
                </form>
            </div>
        </div>
    </div>

    <script>
        // Email validation for signup form
        document.getElementById('signupEmail').addEventListener('blur', function () {
            const email = this.value;
            fetch(`checkEmail?email=${email}`)
                .then(response => response.json())
                .then(data => {
                    if (data.exists) {
                        document.getElementById('emailError').textContent = "This email is already registered.";
                    } else {
                        document.getElementById('emailError').textContent = "";
                    }
                })
                .catch(error => console.error('Error:', error));
        });
    </script>
</body>
</html> 
