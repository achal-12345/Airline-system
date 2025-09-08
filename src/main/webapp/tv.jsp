<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Smart TV</title>
    <!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
        /* General Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        /* Navbar Styles */
        .navbar {
            padding: 10px 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-size: 1.5rem;
            font-weight: bold;
        }

        .navbar-nav {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
            gap: 20px;
        }

        .nav-item {
            list-style: none;
        }

        .nav-link {
            font-size: 16px;
            text-decoration: none;
            color: #333;
            transition: color 0.2s ease;
        }

        .nav-link:hover {
            color: #007bff;
        }

        .nav-link.active {
            font-weight: bold;
            color: #007bff;
        }

        .ms-auto {
            margin-left: auto;
            margin-top: -30px;
        }

        /* Hero Section */
        .hero {
            background: url('${pageContext.request.contextPath}/images/t4.avif') no-repeat center center/cover;
            color: red;
            padding: 80px 20px;
            text-align: center;
            border-bottom: 4px solid #007bff;
            height: 600px;
        }

        .hero h1 {
            font-size: 3rem;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 1.2rem;
        }

        /* Card Section */
        .card-container {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            justify-content: space-between;
              margin-top: 5rem;
        }

        .card {
            flex: 1 1 calc(33.33% - 1rem);
            border: 1px solid #ddd;
            padding: 1rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 1rem;
         /* Set your desired maximum width */
        }
         .card-img-top {
        max-width: 100%; /* Ensures image doesn't exceed the card's width */
        max-height: 300px; /* Set your desired maximum height */
        object-fit: cover; /* Ensures the image maintains its aspect ratio and fits within the bounds */
    }
        /* Footer */
        footer {
            background-color: #f8f9fa;
            padding: 20px;
            text-align: center;
            margin-top: 40px;
            border-top: 1px solid #eaeaea;
        }

        footer p {
            margin: 0;
            color: #666;
        }

        footer a {
            color: #007bff;
            text-decoration: none;
            margin: 0 5px;
        }

        footer a:hover {
            text-decoration: underline;
        }
        .row{
           dsplay:flex;
        }
         .minimized-button{
          padding: 5px 10px; /* Reduce padding */
      font-size: 12px;  /* Smaller text */
      background-color: #4CAF50; /* Button background */
      color: white; /* Text color */
      border: none; /* Remove border */
      border-radius: 5px; /* Rounded corners */
      cursor: pointer; /* Pointer on hover */}
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">Home Haven</a>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/index.jsp">Home</a>
                </li>
            </ul>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1>Welcome to Smart TV</h1>
            <p>Your one-stop shop for premium Smart TV and equipment.</p>
        </div>
    </section>

    <!-- Washing Card Section -->
    <!-- Washing Card Section -->
<div class="container-fluid mt-5">
  <div class="container mt-5">
    <!-- Section Heading -->
    <div class="text-center mb-5">
      <h2 class="fw-bold">Exclusive Smart TV Offers</h2>
      <p>Find the best Smart TVs at unbeatable prices. Shop now and take advantage of our special offers!</p>
    </div>

    <!-- Cards Row -->
   <section>
     <div class="row">
<!-- Card 1 -->

<!-- Card 1 -->
<div class="card" data-price="50000">
    <img src="${pageContext.request.contextPath}/images/t1.avif" class="card-img-top" alt="Smart TV X1">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV X1</h5>
        <p class="card-text">4K Ultra HD TV</p>
        <p class="fw-bold text-success">Price: ₹50,000</p>
        <p class="text-danger" id="stock1"></p>
        <div class="d-flex justify-content-between mt-auto">
            <!-- Form for Add to Cart -->
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV X1">
                <input type="hidden" name="itemPrice" value="50000">
                <input type="hidden" name="itemId" value="1">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <!-- Buy Now Button -->
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+X1&price=50000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Card 2 -->
<div class="card" data-price="30000">
    <img src="${pageContext.request.contextPath}/images/t2.avif" class="card-img-top" alt="Smart TV Y2">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV Y2</h5>
        <p class="card-text">Full HD TV</p>
        <p class="fw-bold text-success">Price: ₹30,000</p>
        <p class="text-danger" id="stock2"></p>
        <div class="d-flex justify-content-between mt-auto">
            <!-- Form for Add to Cart -->
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV Y2">
                <input type="hidden" name="itemPrice" value="30000">
                <input type="hidden" name="itemId" value="2">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <!-- Buy Now Button -->
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+Y2&price=30000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Repeat for other cards with appropriate details -->
<!-- Card 3 -->
<div class="card" data-price="45000">
    <img src="${pageContext.request.contextPath}/images/t3.avif" class="card-img-top" alt="Smart TV Z3">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV Z3</h5>
        <p class="card-text">LED Smart TV with HDR</p>
        <p class="fw-bold text-success">Price: ₹45,000</p>
        <p class="text-danger" id="stock3"></p>
        <div class="d-flex justify-content-between mt-auto">
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV Z3">
                <input type="hidden" name="itemPrice" value="45000">
                <input type="hidden" name="itemId" value="3">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+Z3&price=45000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Card 4 -->
<div class="card" data-price="35000">
    <img src="${pageContext.request.contextPath}/images/t4.avif" class="card-img-top" alt="Smart TV A4">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV A4</h5>
        <p class="card-text">Android TV with Dolby Audio</p>
        <p class="fw-bold text-success">Price: ₹35,000</p>
        <p class="text-danger" id="stock4"></p>
        <div class="d-flex justify-content-between mt-auto">
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV A4">
                <input type="hidden" name="itemPrice" value="35000">
                <input type="hidden" name="itemId" value="4">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+A4&price=35000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Card 5 -->
<div class="card" data-price="40000">
    <img src="${pageContext.request.contextPath}/images/t5.avif" class="card-img-top" alt="Smart TV B5">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV B5</h5>
        <p class="card-text">Curved LED TV with 4K Display</p>
        <p class="fw-bold text-success">Price: ₹40,000</p>
        <p class="text-danger" id="stock5"></p>
        <div class="d-flex justify-content-between mt-auto">
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV B5">
                <input type="hidden" name="itemPrice" value="40000">
                <input type="hidden" name="itemId" value="5">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+B5&price=40000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Card 6 -->
<div class="card" data-price="32000">
    <img src="${pageContext.request.contextPath}/images/t6.avif" class="card-img-top" alt="Smart TV C6">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV C6</h5>
        <p class="card-text">32-inch HD Smart TV</p>
        <p class="fw-bold text-success">Price: ₹32,000</p>
        <p class="text-danger" id="stock6"></p>
        <div class="d-flex justify-content-between mt-auto">
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV C6">
                <input type="hidden" name="itemPrice" value="32000">
                <input type="hidden" name="itemId" value="6">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+C6&price=32000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Card 7 -->
<div class="card" data-price="55000">
    <img src="${pageContext.request.contextPath}/images/t7.avif" class="card-img-top" alt="Smart TV D7">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV D7</h5>
        <p class="card-text">Premium OLED TV</p>
        <p class="fw-bold text-success">Price: ₹55,000</p>
        <p class="text-danger" id="stock7"></p>
        <div class="d-flex justify-content-between mt-auto">
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV D7">
                <input type="hidden" name="itemPrice" value="55000">
                <input type="hidden" name="itemId" value="7">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+D7&price=55000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Card 8 -->
<div class="card" data-price="60000">
    <img src="${pageContext.request.contextPath}/images/t8.avif" class="card-img-top" alt="Smart TV E8">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV E8</h5>
        <p class="card-text">QLED 4K Smart TV</p>
        <p class="fw-bold text-success">Price: ₹60,000</p>
        <p class="text-danger" id="stock8"></p>
        <div class="d-flex justify-content-between mt-auto">
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV E8">
                <input type="hidden" name="itemPrice" value="60000">
                <input type="hidden" name="itemId" value="8">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+E8&price=60000'">Buy Now</button>
        </div>
    </div>
</div>

<!-- Card 9 -->
<div class="card" data-price="70000">
    <img src="${pageContext.request.contextPath}/images/t9.avif" class="card-img-top" alt="Smart TV F9">
    <div class="card-body d-flex flex-column">
        <h5 class="card-title">Smart TV F9</h5>
        <p class="card-text">8K Ultra HD Smart TV</p>
        <p class="fw-bold text-success">Price: ₹70,000</p>
        <p class="text-danger" id="stock9"></p>
        <div class="d-flex justify-content-between mt-auto">
            <form action="index.jsp" method="POST">
                <input type="hidden" name="itemName" value="Smart TV F9">
                <input type="hidden" name="itemPrice" value="70000">
                <input type="hidden" name="itemId" value="9">
                <button type="submit" class="btn btn-secondary">Add to Cart</button>
            </form>
            <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Smart+TV+F9&price=70000'">Buy Now</button>
        </div>
    </div>
</div>

</div>
   </section>
    <!-- Footer -->
    <footer>
        <div class="container">
            <p>&copy; 2025 Fitness Products. All Rights Reserved.</p>
            <p>
                <a href="${pageContext.request.contextPath}/index.jsp">Home</a> |
                <a href="${pageContext.request.contextPath}/contact.jsp">Contact Us</a> |
                <a href="${pageContext.request.contextPath}/about.jsp">About Us</a>
            </p>
        </div>
    </footer>
    <script>
    // Function to generate a random number between 1 and 20
    function generateRandomStock() {
        return Math.floor(Math.random() * 20) + 1;
    }

    // Function to add random stock availability message to each card
    window.onload = function() {
        document.getElementById("stock1").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock2").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock3").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock4").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock5").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock6").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock7").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock8").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
        document.getElementById("stock9").innerHTML = "Only " + generateRandomStock() + " product(s) left!";
    }
</script>
    
</body>
</html>
