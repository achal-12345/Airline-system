<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bed</title>  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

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
            background: url('${pageContext.request.contextPath}/images/b3.avif') no-repeat center center/cover;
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
   display: flex;
}

    </style>
</head>
<body>

    <!-- Navbar -->
    <!-- Navbar --><nav class="navbar navbar-expand-lg navbar-light bg-light">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Navbar</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="#">Home</a>
        </li>
        <!-- Sort By Dropdown in Navbar -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Sort By
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="#" id="sortLowToHigh">Price Low to High</a></li>
            <li><a class="dropdown-item" href="#" id="sortHighToLow">Price High to Low</a></li>
          </ul>
        </li>
      </ul>
    </div>
  </div>
</nav>
    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1>Welcome to Bed</h1>
            <p>Your one-stop shop for premium Bed and equipment.</p>
        </div>
    </section>

    <!-- Washing Card Section -->
    <!-- Washing Card Section -->
<div class="container-fluid mt-5">
  <div class="container mt-5">
    <!-- Section Heading -->
    <div class="text-center mb-5">
      <h2 class="fw-bold">Exclusive Bed Offers</h2>
      <p>Find the best Beds at unbeatable prices. Shop now and take advantage of our special offers!</p>
    </div>

    <!-- Cards Row -->
       <section>
  <div class="row" id="productCards">
    <!-- Card 1 -->
   
<!-- Card 1 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="14999">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b1.avif" class="card-img-top img-fluid" alt="Bed 1">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 1</h5>
      <p class="card-text">Durable and affordable Bed for everyday use.</p>
      <p class="fw-bold text-success">Price: ₹14,999</p>
      <p class="text-danger" id="stock1"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 1">
          <input type="hidden" name="itemPrice" value="14999">
          <input type="hidden" name="itemId" value="1">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+1&price=14999'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 2 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="18499">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b2.avif" class="card-img-top img-fluid" alt="Bed 2">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 2</h5>
      <p class="card-text">Energy-efficient Bed for modern households.</p>
      <p class="fw-bold text-success">Price: ₹18,499</p>
      <p class="text-danger" id="stock2"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 2">
          <input type="hidden" name="itemPrice" value="18499">
          <input type="hidden" name="itemId" value="2">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+2&price=18499'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 3 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="12999">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b3.avif" class="card-img-top img-fluid" alt="Bed 3">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 3</h5>
      <p class="card-text">Compact Bed, perfect for small spaces.</p>
      <p class="fw-bold text-success">Price: ₹12,999</p>
      <p class="text-danger" id="stock3"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 3">
          <input type="hidden" name="itemPrice" value="12999">
          <input type="hidden" name="itemId" value="3">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+3&price=12999'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 4 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="22999">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b4.avif" class="card-img-top img-fluid" alt="Bed 4">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 4</h5>
      <p class="card-text">Premium Bed with advanced features.</p>
      <p class="fw-bold text-success">Price: ₹22,999</p>
      <p class="text-danger" id="stock4"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 4">
          <input type="hidden" name="itemPrice" value="22999">
          <input type="hidden" name="itemId" value="4">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+4&price=22999'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 5 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="19999">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b5.avif" class="card-img-top img-fluid" alt="Bed 5">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 5</h5>
      <p class="card-text">High-capacity Bed for large families.</p>
      <p class="fw-bold text-success">Price: ₹19,999</p>
      <p class="text-danger" id="stock5"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 5">
          <input type="hidden" name="itemPrice" value="19999">
          <input type="hidden" name="itemId" value="5">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+5&price=19999'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 6 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="25499">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b6.avif" class="card-img-top img-fluid" alt="Bed 6">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 6</h5>
      <p class="card-text">Advanced Bed with smart technology.</p>
      <p class="fw-bold text-success">Price: ₹25,499</p>
      <p class="text-danger" id="stock6"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 6">
          <input type="hidden" name="itemPrice" value="25499">
          <input type="hidden" name="itemId" value="6">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+6&price=25499'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 7 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="16499">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b7.avif" class="card-img-top img-fluid" alt="Bed 7">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 7</h5>
      <p class="card-text">Efficient Bed for quick and easy use.</p>
      <p class="fw-bold text-success">Price: ₹16,499</p>
      <p class="text-danger" id="stock7"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 7">
          <input type="hidden" name="itemPrice" value="16499">
          <input type="hidden" name="itemId" value="7">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+7&price=16499'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 8 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="21999">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b8.avif" class="card-img-top img-fluid" alt="Bed 8">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 8</h5>
      <p class="card-text">Stylish Bed for modern homes.</p>
      <p class="fw-bold text-success">Price: ₹21,999</p>
      <p class="text-danger" id="stock8"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 8">
          <input type="hidden" name="itemPrice" value="21999">
          <input type="hidden" name="itemId" value="8">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+8&price=21999'">Buy Now</button>
      </div>
    </div>
  </div>
</div>

<!-- Card 9 -->
<div class="col-12 col-md-4 col-lg-4 mt-5 card" data-price="23999">
  <div class="card h-100 mb-4">
    <img src="${pageContext.request.contextPath}/images/b9.avif" class="card-img-top img-fluid" alt="Bed 9">
    <div class="card-body d-flex flex-column">
      <h5 class="card-title">Bed Model 9</h5>
      <p class="card-text">Elegant Bed with soft cushioning.</p>
      <p class="fw-bold text-success">Price: ₹23,999</p>
      <p class="text-danger" id="stock9"></p>
      <div class="d-flex justify-content-between mt-auto">
        <!-- Form for Add to Cart -->
        <form action="index.jsp" method="POST">
          <input type="hidden" name="itemName" value="Bed Model 9">
          <input type="hidden" name="itemPrice" value="23999">
          <input type="hidden" name="itemId" value="9">
          <button type="submit" class="btn btn-secondary">Add to Cart</button>
        </form>
        <!-- Buy Now Button -->
        <button class="btn btn-primary" onclick="location.href='payment.jsp?name=Bed+Model+9&price=23999'">Buy Now</button>
      </div>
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

        // Sorting event listeners
        document.getElementById('sortLowToHigh').addEventListener('click', function() {
            sortCards('lowToHigh');
        });

        document.getElementById('sortHighToLow').addEventListener('click', function() {
            sortCards('highToLow');
        });
    }

    // Function to sort the product cards by price
    function sortCards(order) {
        const productCards = document.getElementById('productCards');
        const cards = Array.from(productCards.getElementsByClassName('card'));

        // Sorting cards based on the price attribute
        cards.sort((a, b) => {
            const priceA = parseInt(a.getAttribute('data-price'));
            const priceB = parseInt(b.getAttribute('data-price'));

            if (order === 'lowToHigh') {
                return priceA - priceB;
            } else {
                return priceB - priceA;
            }
        });

        // Reorder the cards in the DOM
        cards.forEach(card => productCards.appendChild(card));
    }
</script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
