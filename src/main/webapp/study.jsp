<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Study Table</title>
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
            background: url('${pageContext.request.contextPath}/images/s11.avif') no-repeat center center/cover;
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
            max-width: 100%;
            max-height: 300px;
            object-fit: cover;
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
    <section class="hero" >
        <div class="container">
            <h1>Welcome to Study Table</h1>
            <p>Your one-stop shop for premium Study Tables and equipment.</p>
        </div>
    </section>

    <!-- Card Section -->
    <div class="container-fluid mt-5">
        <div class="container mt-5">
            <!-- Section Heading -->
            <div class="text-center mb-5">
                <h2 class="fw-bold">Exclusive Study Table Offers</h2>
                <p>Find the best Study Tables at unbeatable prices. Shop now and take advantage of our special offers!</p>
            </div>

          <section>
          <!-- Cards Row -->
<div class="row">
    <!-- Card 1 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s1.avif" class="card-img-top img-fluid" alt="Study Table 1">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Ergonomic Study Table</h5>
                <p class="card-text">Designed for ultimate comfort and productivity, perfect for long hours of study.</p>
                <p class="fw-bold text-success">Price: ₹14,499</p>
                <p class="text-danger" id="stock1"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Ergonomic Study Table">
                        <input type="hidden" name="itemPrice" value="14499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Ergonomic+Study+Table&description=Designed+for+ultimate+comfort+and+productivity%2C+perfect+for+long+hours+of+study.&price=14499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 2 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s2.avif" class="card-img-top img-fluid" alt="Study Table 2">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Compact Wooden Table</h5>
                <p class="card-text">A sleek and stylish table ideal for small study spaces.</p>
                <p class="fw-bold text-success">Price: ₹18,999</p>
                <p class="text-danger" id="stock2"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Compact Wooden Table">
                        <input type="hidden" name="itemPrice" value="18999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Compact+Wooden+Table&description=Sleek+and+stylish+table+ideal+for+small+study+spaces.&price=18999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 3 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s3.avif" class="card-img-top img-fluid" alt="Study Table 3">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Adjustable Height Table</h5>
                <p class="card-text">Perfect for users who want flexibility with height adjustments.</p>
                <p class="fw-bold text-success">Price: ₹17,999</p>
                <p class="text-danger" id="stock3"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Adjustable Height Table">
                        <input type="hidden" name="itemPrice" value="17999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Adjustable+Height+Table&description=Perfect+for+users+who+want+flexibility+with+height+adjustments.&price=17999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 4 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s4.avif" class="card-img-top img-fluid" alt="Study Table 4">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Modern Desk Table</h5>
                <p class="card-text">Features a contemporary design with ample storage options.</p>
                <p class="fw-bold text-success">Price: ₹20,499</p>
                <p class="text-danger" id="stock4"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Modern Desk Table">
                        <input type="hidden" name="itemPrice" value="20499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Modern+Desk+Table&description=Features+a+contemporary+design+with+ample+storage+options.&price=20499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 5 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s5.avif" class="card-img-top img-fluid" alt="Study Table 5">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Minimalist Study Desk</h5>
                <p class="card-text">A simple and functional table for focused study sessions.</p>
                <p class="fw-bold text-success">Price: ₹15,999</p>
                <p class="text-danger" id="stock5"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Minimalist Study Desk">
                        <input type="hidden" name="itemPrice" value="15999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Minimalist+Study+Desk&description=A+simple+and+functional+table+for+focused+study+sessions.&price=15999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 6 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s11.avif" class="card-img-top img-fluid" alt="Study Table 6">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Executive Study Table</h5>
                <p class="card-text">Designed for professionals, offering a luxurious finish and premium build.</p>
                <p class="fw-bold text-success">Price: ₹26,499</p>
                <p class="text-danger" id="stock6"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Executive Study Table">
                        <input type="hidden" name="itemPrice" value="26499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Executive+Study+Table&description=Designed+for+professionals%2C+offering+a+luxurious+finish+and+premium+build.&price=26499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 7 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s7.avif" class="card-img-top img-fluid" alt="Study Table 7">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Foldable Study Table</h5>
                <p class="card-text">Portable and easy to store, great for flexible study spaces.</p>
                <p class="fw-bold text-success">Price: ₹12,999</p>
                <p class="text-danger" id="stock7"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Foldable Study Table">
                        <input type="hidden" name="itemPrice" value="12999">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Foldable+Study+Table&description=Portable+and+easy+to+store%2C+great+for+flexible+study+spaces.&price=12999'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Card 8 -->
    <div class="col-12 col-md-4 col-lg-4 mt-5">
        <div class="card h-100 mb-4">
            <img src="${pageContext.request.contextPath}/images/s8.avif" class="card-img-top img-fluid" alt="Study Table 8">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title">Classic Wooden Desk</h5>
                <p class="card-text">A timeless design that complements any room decor.</p>
                <p class="fw-bold text-success">Price: ₹19,499</p>
                <p class="text-danger" id="stock8"></p>
                <div class="d-flex justify-content-between mt-auto">
                    <form action="index.jsp" method="POST">
                        <input type="hidden" name="itemName" value="Classic Wooden Desk">
                        <input type="hidden" name="itemPrice" value="19499">
                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                    </form>
                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Classic+Wooden+Desk&description=A+timeless+design+that+complements+any+room+decor.&price=19499'">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

          <!-- Card 9 --><!-- Card 9 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/s10.avif" class="card-img-top img-fluid" alt="Study Table 9">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Industrial Study Table</h5>
            <p class="card-text">A rugged and durable design, perfect for industrial-themed spaces.</p>
            <p class="fw-bold text-success">Price: ₹16,999</p>
            <p class="text-danger" id="stock9"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Industrial Study Table">
                    <input type="hidden" name="itemPrice" value="16999">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Industrial+Study+Table&description=A+rugged+and+durable+design%2C+perfect+for+industrial-themed+spaces.&price=16999'">Buy Now</button>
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
        <p>&copy; 2025 Study Tables. All Rights Reserved.</p>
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
    <!-- Bootstrap JS & Dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
