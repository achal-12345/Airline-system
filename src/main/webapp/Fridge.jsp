<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
   <title>Fridge Rental</title>
    <style>
        /* General Styles */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }

        nav {
            background-color: #333;
            color: white;
            padding: 1rem;
        }

        nav ul {
            list-style-type: none;
            padding: 0;
            text-align: center;
        }

        nav ul li {
            display: inline;
            margin-right: 20px;
        }

        nav ul li a {
            color: white;
            text-decoration: none;
            font-size: 1.1rem;
        }

        nav ul li a:hover {
            text-decoration: underline;
        }

        /* Hero Section */
        .hero {
            background: #0d6efd;
            color: white;
            padding: 60px 0;
            text-align: center;
        }

        .hero h1 {
            font-size: 2.5rem;
        }

        .hero p {
            font-size: 1.2rem;
        }

        /* Card Section */
        .card-section {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            margin: 20px;
        }

        .card {
            width: 100%;
            max-width: 350px; /* Increased card width */
            margin: 15px;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .card-body {
            padding: 15px;
        }

        .card-title {
            font-size: 1.4rem;
            margin-bottom: 10px;
        }

        .card-text {
            font-size: 1rem;
            margin-bottom: 10px;
        }

        .fw-bold {
            font-weight: bold;
        }

        .text-success {
            color: #28a745;
        }

        .btn {
            width: 100%;
            padding: 10px;
            background-color: #0d6efd;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1.1rem;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 20px;
            background-color: #333;
            color: white;
            position: absolute;
            width: 100%;
            bottom: 0;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .card-section {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>
    
</head>
<body>
    <!-- Navbar Section -->
    <nav class="navbar">
        <ul>
            <li><a href="#">Home</a></li>
            <li><a href="#">Rentals</a></li>
            <li><a href="#">Contact</a></li>
        </ul>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Welcome to Our Fridge Rental Service</h1>
            <p>Find the best fridges for rent at affordable prices!</p>
        </div>
    </section>

  <!-- Container for cards -->
  <div class="container my-5">
    <div class="row">
      <!-- Card 1 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f1.avif" class="card-img-top" alt="Card 1">
          <div class="card-body">
            <h5 class="card-title">Compact Fridge</h5>
            <p class="card-text">A sleek, compact fridge ideal for small spaces.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Compact Fridge for ₹12,999 and get an offer"
              onclick="location.href='/payment.jsp?name=Compact+Fridge&description=Sleek%2C+compact+fridge+ideal+for+small+spaces.&price=12999'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
      <!-- Card 2 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f2.avif" class="card-img-top" alt="Card 2">
          <div class="card-body">
            <h5 class="card-title">Mini Fridge</h5>
            <p class="card-text">Perfect for small apartments or dorm rooms.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Mini Fridge for ₹9,999 and get an offer"
              onclick="location.href='/payment.jsp?name=Mini+Fridge&description=Perfect+for+small+apartments+or+dorm+rooms.&price=9999'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
      <!-- Card 3 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f3.avif" class="card-img-top" alt="Card 3">
          <div class="card-body">
            <h5 class="card-title">Double Door Fridge</h5>
            <p class="card-text">Spacious with a separate freezer compartment.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Double Door Fridge for ₹18,499 and get an offer"
              onclick="location.href='/payment.jsp?name=Double+Door+Fridge&description=Spacious+with+a+separate+freezer+compartment.&price=18499'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
    </div>
    <div class="row">
      <!-- Card 4 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f4.avif" class="card-img-top" alt="Card 4">
          <div class="card-body">
            <h5 class="card-title">French Door Fridge</h5>
            <p class="card-text">Elegant design with ample storage space.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy French Door Fridge for ₹25,499 and get an offer"
              onclick="location.href='/payment.jsp?name=French+Door+Fridge&description=Elegant+design+with+ample+storage+space.&price=25499'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
      <!-- Card 5 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f5.avif" class="card-img-top" alt="Card 5">
          <div class="card-body">
            <h5 class="card-title">Side by Side Fridge</h5>
            <p class="card-text">Large capacity with modern features.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Side by Side Fridge for ₹32,999 and get an offer"
              onclick="location.href='/payment.jsp?name=Side+by+Side+Fridge&description=Large+capacity+with+modern+features.&price=32999'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
      <!-- Card 6 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f6.avif" class="card-img-top" alt="Card 6">
          <div class="card-body">
            <h5 class="card-title">Smart Fridge</h5>
            <p class="card-text">A fridge with Wi-Fi and smart features for modern living.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Compact Fridge for ₹12,999 and get an offer"
        onclick="location.href='/payment.jsp?name=Compact+Fridge&description=Sleek%2C+compact+fridge+ideal+for+small+spaces.&price=12999'">
    Buy Now & Get Offer
</button>

          </div>
        </div>
      </div>
      
       <!-- Card 1 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f7.avif" class="card-img-top" alt="Card 1">
          <div class="card-body">
            <h5 class="card-title">Compact Fridge</h5>
            <p class="card-text">A sleek, compact fridge ideal for small spaces.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Compact Fridge for ₹12,999 and get an offer"
              onclick="location.href='/payment.jsp?name=Compact+Fridge&description=Sleek%2C+compact+fridge+ideal+for+small+spaces.&price=12999'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
      <!-- Card 2 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f8.avif" class="card-img-top" alt="Card 2">
          <div class="card-body">
            <h5 class="card-title">Mini Fridge</h5>
            <p class="card-text">Perfect for small apartments or dorm rooms.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Mini Fridge for ₹9,999 and get an offer"
              onclick="location.href='/payment.jsp?name=Mini+Fridge&description=Perfect+for+small+apartments+or+dorm+rooms.&price=9999'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
      <!-- Card 3 -->
      <div class="col-md-4 mb-4">
        <div class="card">
          <img src="${pageContext.request.contextPath}/images/f9.avif" class="card-img-top" alt="Card 3">
          <div class="card-body">
            <h5 class="card-title">Double Door Fridge</h5>
            <p class="card-text">Spacious with a separate freezer compartment.</p>
            <button class="btn btn-primary mt-3" aria-label="Buy Double Door Fridge for ₹18,499 and get an offer"
              onclick="location.href='/payment.jsp?name=Double+Door+Fridge&description=Spacious+with+a+separate+freezer+compartment.&price=18499'">
              Buy Now & Get Offer
            </button>
          </div>
        </div>
      </div>
    </div>
    </div>
  </div>

  <!-- Footer -->
  <footer class="bg-dark text-white text-center py-3">
    <p>&copy; 2025 Your Website. All Rights Reserved.</p>
  </footer>

  <!-- Bootstrap JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
