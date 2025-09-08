<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Water Purifier</title>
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
            background: url('${pageContext.request.contextPath}/images/p11.avif') no-repeat center center/cover;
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

        .row {
            display: flex;
        }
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
            <h1>Welcome to Water Purifier</h1>
            <p>Your one-stop shop for premium Water Purifier and equipment.</p>
        </div>
    </section>

    <!-- Washing Card Section -->
    <div class="container-fluid mt-5">
        <div class="container mt-5">
            <!-- Section Heading -->
            <div class="text-center mb-5">
                <h2 class="fw-bold">Exclusive Water Purifier Offers</h2>
                <p>Find the best Water Purifiers at unbeatable prices. Shop now and take advantage of our special offers!</p>
            </div>

            <!-- Cards Row -->
<section>
<div class="row">
    <!-- Card 1 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/p12.avif" class="card-img-top img-fluid" alt="Water Purifier 1">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Water Purifier Model 1</h5>
                <p class="card-text">Durable and affordable Water Purifier for everyday use.</p>
                <p class="fw-bold text-success">Price: ₹14,999</p>
                <p class="text-danger" id="stock1"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Water Purifier Model 1">
                        <input type="hidden" name="itemPrice" value="14999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+1&description=Durable+and+affordable+Water+Purifier+for+everyday+use.&price=14999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 2 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/p2.avif" class="card-img-top img-fluid" alt="Water Purifier 2">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Water Purifier Model 2</h5>
                <p class="card-text">Energy-efficient Water Purifier for modern households.</p>
                <p class="fw-bold text-success">Price: ₹18,499</p>
                <p class="text-danger" id="stock2"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Water Purifier Model 2">
                        <input type="hidden" name="itemPrice" value="18499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+2&description=Energy-efficient+Water+Purifier+for+modern+households.&price=18499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 3 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/p3.avif" class="card-img-top img-fluid" alt="Water Purifier 3">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Water Purifier Model 3</h5>
                <p class="card-text">Compact Water Purifier, perfect for small spaces.</p>
                <p class="fw-bold text-success">Price: ₹12,999</p>
                <p class="text-danger" id="stock3"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Water Purifier Model 3">
                        <input type="hidden" name="itemPrice" value="12999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+3&description=Compact+Water+Purifier%2C+perfect+for+small+spaces.&price=12999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 4 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/p4.avif" class="card-img-top img-fluid" alt="Water Purifier 4">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Water Purifier Model 4</h5>
                <p class="card-text">Premium Water Purifier with advanced features.</p>
                <p class="fw-bold text-success">Price: ₹22,999</p>
                <p class="text-danger" id="stock4"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Water Purifier Model 4">
                        <input type="hidden" name="itemPrice" value="22999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+4&description=Premium+Water+Purifier+with+advanced+features.&price=22999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 5 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/p5.avif" class="card-img-top img-fluid" alt="Water Purifier 5">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Water Purifier Model 5</h5>
                <p class="card-text">High-capacity Water Purifier for large families.</p>
                <p class="fw-bold text-success">Price: ₹19,999</p>
                <p class="text-danger" id="stock5"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Water Purifier Model 5">
                        <input type="hidden" name="itemPrice" value="19999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+5&description=High-capacity+Water+Purifier+for+large+families.&price=19999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Additional Cards can be added similarly -->
    <!-- Card 6 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/p6.avif" class="card-img-top img-fluid" alt="Water Purifier 6">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Water Purifier Model 6</h5>
            <p class="card-text">Advanced Water Purifier with smart technology.</p>
            <p class="fw-bold text-success">Price: ₹25,499</p>
            <button class="btn btn-primary mt-auto" aria-label="Buy Water Purifier Model 6 for ₹25,499 and get an offer"
                onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+6&description=Advanced+Water+Purifier+with+smart+technology.&price=25499'">
                Buy Now & Get Offer
            </button>
        </div>
    </div>
</div>

<!-- Card 7 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/p7.avif" class="card-img-top img-fluid" alt="Water Purifier 7">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Water Purifier Model 7</h5>
            <p class="card-text">Efficient Water Purifier for quick and easy laundry.</p>
            <p class="fw-bold text-success">Price: ₹16,499</p>
            <button class="btn btn-primary mt-auto" aria-label="Buy Water Purifier Model 7 for ₹16,499 and get an offer"
                onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+7&description=Efficient+Water+Purifier+for+quick+and+easy+laundry.&price=16499'">
                Buy Now & Get Offer
            </button>
        </div>
    </div>
</div>

<!-- Card 8 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/p8.avif" class="card-img-top img-fluid" alt="Water Purifier 8">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Water Purifier Model 8</h5>
            <p class="card-text">Compact and stylish Water Purifier for modern homes.</p>
            <p class="fw-bold text-success">Price: ₹15,999</p>
            <button class="btn btn-primary mt-auto" aria-label="Buy Water Purifier Model 8 for ₹15,999 and get an offer"
                onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+8&description=Compact+and+stylish+Water+Purifier+for+modern+homes.&price=15999'">
                Buy Now & Get Offer
            </button>
        </div>
    </div>
</div>

<!-- Card 9 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/p10.avif" class="card-img-top img-fluid" alt="Water Purifier 9">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Water Purifier Model 9</h5>
            <p class="card-text">Heavy-duty Water Purifier for industrial-grade usage.</p>
            <p class="fw-bold text-success">Price: ₹28,999</p>
            <button class="btn btn-primary mt-auto" aria-label="Buy Water Purifier Model 9 for ₹28,999 and get an offer"
                onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Water+Purifier+Model+9&description=Heavy-duty+Water+Purifier+for+industrial-grade+usage.&price=28999'">
                Buy Now & Get Offer
            </button>
        </div>
    </div>
</div>
    
</div>

</section>
        </div>
    </div>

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

    <!-- Bootstrap JS and dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.min.js"></script>
</body>
</html>
