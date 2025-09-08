<%@ page session="true" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chair</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* Add your existing styles here */
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">Home Haven</a>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="cart.jsp">
                        <i class="fas fa-shopping-cart"></i> Cart (<span id="cart-count">
                            <%= session.getAttribute("cart") != null ? ((List)session.getAttribute("cart")).size() : 0 %>
                        </span>)
                    </a>
                </li>
            </ul>
        </div>
    </nav>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chair</title>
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
            background: url('${pageContext.request.contextPath}/images/chome.avif') no-repeat center center/cover;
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

        .minimized-button {
            padding: 5px 10px;
            font-size: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</head>
<body>

  <section class="hero">
    <div class="container">
        <h1>Welcome to Chair</h1>
        <p>Your one-stop shop for premium Chair and equipment.</p>
    </div>
</section>

<div class="container-fluid mt-5">
    <div class="container mt-5">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Exclusive Chair Offers</h2>
            <p>Find the best Chairs at unbeatable prices. Shop now and take advantage of our special offers!</p>
        </div>

      <section>
                <div class="row">
                    <!-- Card 1 -->
                    <div class="col-12 col-md-4 col-lg-4 mt-5">
                        <div class="card h-100 mb-4">
                            <img src="${pageContext.request.contextPath}/images/c1.avif" class="card-img-top img-fluid" alt="Smart TV 1">
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title">Smart TV Model 1</h5>
                                <p class="card-text">Premium Smart TV with 4K resolution and HDR.</p>
                                <p class="fw-bold text-success">Price: 30,999</p>
                                <p class="text-danger" id="stock1"></p>
                                <div class="d-flex justify-content-between mt-auto">
                                    <form action="index.jsp" method="POST">
                                        <input type="hidden" name="itemName" value="Smart TV Model 1">
                                        <input type="hidden" name="itemPrice" value="30999">
                                        <button type="submit" class="btn btn-secondary">Add to Cart</button>
                                    </form>
                                    <button class="btn btn-primary minimized-button" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+1&description=Premium+Smart+TV+with+4K+resolution+and+HDR&price=30999'">Buy Now</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Other Cards -->
                    <!-- Card 2 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c2.avif" class="card-img-top img-fluid" alt="Smart TV 2">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 2</h5>
            <p class="card-text">Stylish design with full HD resolution.</p>
            <p class="fw-bold text-success">Price: 18,499</p>
            <p class="text-danger" id="stock2"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 2">
                    <input type="hidden" name="itemPrice" value="18499">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+2&description=Stylish+design+with+full+HD+resolution&price=18499'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Card 3 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c3.avif" class="card-img-top img-fluid" alt="Smart TV 3">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 3</h5>
            <p class="card-text">Full HD TV with built-in Wi-Fi for streaming.</p>
            <p class="fw-bold text-success">Price: 22,999</p>
            <p class="text-danger" id="stock3"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 3">
                    <input type="hidden" name="itemPrice" value="22999">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+3&description=Full+HD+TV+with+built-in+Wi-Fi+for+streaming&price=22999'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Card 4 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c4.avif" class="card-img-top img-fluid" alt="Smart TV 4">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 4</h5>
            <p class="card-text">Affordable 4K Smart TV for family entertainment.</p>
            <p class="fw-bold text-success">Price: 19,499</p>
            <p class="text-danger" id="stock4"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 4">
                    <input type="hidden" name="itemPrice" value="19499">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+4&description=Affordable+4K+Smart+TV+for+family+entertainment&price=19499'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Card 5 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c5.avif" class="card-img-top img-fluid" alt="Smart TV 5">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 5</h5>
            <p class="card-text">LED TV with clear display and easy-to-use interface.</p>
            <p class="fw-bold text-success">Price: 17,499</p>
            <p class="text-danger" id="stock5"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 5">
                    <input type="hidden" name="itemPrice" value="17499">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+5&description=LED+TV+with+clear+display+and+easy-to-use+interface&price=17499'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Card 6 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c6.avif" class="card-img-top img-fluid" alt="Smart TV 6">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 6</h5>
            <p class="card-text">Ultra HD Smart TV with vibrant display.</p>
            <p class="fw-bold text-success">Price: 25,499</p>
            <p class="text-danger" id="stock6"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 6">
                    <input type="hidden" name="itemPrice" value="25499">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+6&description=Ultra+HD+Smart+TV+with+vibrant+display&price=25499'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Card 7 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c7.avif" class="card-img-top img-fluid" alt="Smart TV 7">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 7</h5>
            <p class="card-text">Slim design Smart TV with powerful audio.</p>
            <p class="fw-bold text-success">Price: 20,999</p>
            <p class="text-danger" id="stock7"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 7">
                    <input type="hidden" name="itemPrice" value="20999">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+7&description=Slim+design+Smart+TV+with+powerful+audio&price=20999'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Card 8 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c8.avif" class="card-img-top img-fluid" alt="Smart TV 8">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 8</h5>
            <p class="card-text">Budget-friendly Smart TV with essential features.</p>
            <p class="fw-bold text-success">Price: 15,499</p>
            <p class="text-danger" id="stock8"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 8">
                    <input type="hidden" name="itemPrice" value="15499">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+8&description=Budget-friendly+Smart+TV+with+essential+features&price=15499'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Card 9 -->
<div class="col-12 col-md-4 col-lg-4 mt-5">
    <div class="card h-100 mb-4">
        <img src="${pageContext.request.contextPath}/images/c9.avif" class="card-img-top img-fluid" alt="Smart TV 9">
        <div class="card-body d-flex flex-column">
            <h5 class="card-title">Smart TV Model 9</h5>
            <p class="card-text">State-of-the-art Smart TV with 8K resolution.</p>
            <p class="fw-bold text-success">Price: 49,999</p>
            <p class="text-danger" id="stock9"></p>
            <div class="d-flex justify-content-between mt-auto">
                <form action="index.jsp" method="POST">
                    <input type="hidden" name="itemName" value="Smart TV Model 9">
                    <input type="hidden" name="itemPrice" value="49999">
                    <button type="submit" class="btn btn-secondary">Add to Cart</button>
                </form>
                <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/payment.jsp?name=Smart+TV+Model+9&description=State-of-the-art+Smart+TV+with+8K+resolution&price=49999'">
                    Buy Now
                </button>
            </div>
        </div>
    </div>
</div>
                    
                    <!-- Add similar structure for other cards (2 to 9) following the pattern above -->
                </div>
            </section>
            

            <!-- Add relevant data for all remaining cards -->
        </div>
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

</body>
</html>

    <footer>
        <div class="container">
            <p>&copy; 2025 Fitness Products. All Rights Reserved.</p>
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
    };
</script>
    <!-- Include FontAwesome for Cart Icon -->
    <script src="https://kit.fontawesome.com/a076d05399.js"></script>

</body>
</html>
