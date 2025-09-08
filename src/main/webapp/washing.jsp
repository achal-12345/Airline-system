<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Washing Machine</title>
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
            background: url('${pageContext.request.contextPath}/images/w1.avif') no-repeat center center/cover;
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
            <h1>Welcome to Washing Machine</h1>
            <p>Your one-stop shop for premium Washing Machine and equipment.</p>
        </div>
    </section>

    <!-- Washing Card Section -->
    <div class="container-fluid mt-5">
        <div class="container mt-5">
            <!-- Section Heading -->
            <div class="text-center mb-5">
                <h2 class="fw-bold">Exclusive Washing Machine Offers</h2>
                <p>Find the best washing machines at unbeatable prices. Shop now and take advantage of our special offers!</p>
            </div>
	<section>
	<!-- Cards Row -->
<div class="row">
    <!-- Card 1 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w10.avif" class="card-img-top img-fluid" alt="Washing Machine 1">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 1</h5>
                <p class="card-text">Durable and affordable washing machine for everyday use.</p>
                <p class="fw-bold text-success">Price: ₹14,999</p>
                <p class="text-danger" id="stock1"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 1">
                        <input type="hidden" name="itemPrice" value="14999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+1&description=Durable+and+affordable+washing+machine+for+everyday+use.&price=14999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 2 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w2.avif" class="card-img-top img-fluid" alt="Washing Machine 2">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 2</h5>
                <p class="card-text">Energy-efficient washing machine for modern households.</p>
                <p class="fw-bold text-success">Price: ₹18,499</p>
                <p class="text-danger" id="stock2"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 2">
                        <input type="hidden" name="itemPrice" value="18499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+2&description=Energy-efficient+washing+machine+for+modern+households.&price=18499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 3 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w3.avif" class="card-img-top img-fluid" alt="Washing Machine 3">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 3</h5>
                <p class="card-text">Compact washing machine, perfect for small spaces.</p>
                <p class="fw-bold text-success">Price: ₹12,999</p>
                <p class="text-danger" id="stock3"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 3">
                        <input type="hidden" name="itemPrice" value="12999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+3&description=Compact+washing+machine%2C+perfect+for+small+spaces.&price=12999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 4 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w4.avif" class="card-img-top img-fluid" alt="Washing Machine 4">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 4</h5>
                <p class="card-text">Premium washing machine with advanced features.</p>
                <p class="fw-bold text-success">Price: ₹22,999</p>
                <p class="text-danger" id="stock4"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 4">
                        <input type="hidden" name="itemPrice" value="22999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+4&description=Premium+washing+machine+with+advanced+features.&price=22999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 5 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w5.avif" class="card-img-top img-fluid" alt="Washing Machine 5">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 5</h5>
                <p class="card-text">High-capacity washing machine for large families.</p>
                <p class="fw-bold text-success">Price: ₹19,999</p>
                <p class="text-danger" id="stock5"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 5">
                        <input type="hidden" name="itemPrice" value="19999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+5&description=High-capacity+washing+machine+for+large+families.&price=19999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 6 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w6.avif" class="card-img-top img-fluid" alt="Washing Machine 6">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 6</h5>
                <p class="card-text">Advanced washing machine with smart technology.</p>
                <p class="fw-bold text-success">Price: ₹25,499</p>
                <p class="text-danger" id="stock6"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 6">
                        <input type="hidden" name="itemPrice" value="25499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+6&description=Advanced+washing+machine+with+smart+technology.&price=25499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 7 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w7.avif" class="card-img-top img-fluid" alt="Washing Machine 7">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 7</h5>
                <p class="card-text">Efficient washing machine for quick and easy laundry.</p>
                <p class="fw-bold text-success">Price: ₹16,499</p>
                <p class="text-danger" id="stock7"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 7">
                        <input type="hidden" name="itemPrice" value="16499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+7&description=Efficient+washing+machine+for+quick+and+easy+laundry.&price=16499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 8 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w8.avif" class="card-img-top img-fluid" alt="Washing Machine 8">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 8</h5>
                <p class="card-text">Compact and stylish washing machine for modern homes.</p>
                <p class="fw-bold text-success">Price: ₹15,999</p>
                <p class="text-danger" id="stock8"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 8">
                        <input type="hidden" name="itemPrice" value="15999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+8&description=Compact+and+stylish+washing+machine+for+modern+homes.&price=15999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 9 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/w9.avif" class="card-img-top img-fluid" alt="Washing Machine 9">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Washing Machine Model 9</h5>
                <p class="card-text">Heavy-duty washing machine for industrial-grade usage.</p>
                <p class="fw-bold text-success">Price: ₹28,999</p>
                <p class="text-danger" id="stock9"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Washing Machine Model 9">
                        <input type="hidden" name="itemPrice" value="28999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Washing+Machine+Model+9&description=Heavy-duty+washing+machine+for+industrial-grade+usage.&price=28999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>
</div>
	
	</section>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Home Haven. All rights reserved.</p>
        <p>Follow us on 
            <a href="https://www.facebook.com" target="_blank">Facebook</a> | 
            <a href="https://www.twitter.com" target="_blank">Twitter</a> | 
            <a href="https://www.instagram.com" target="_blank">Instagram</a>
        </p>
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

    <!-- Bootstrap JS, Popper.js -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.min.js"></script>
</body>
</html>
