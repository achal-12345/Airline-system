<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Convection Microwave Rental</title>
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
            background: #e63946;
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
            max-width: 300px;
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
            background-color: #e63946;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1.1rem;
        }

        .btn:hover {
            background-color: #b02433;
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
            <h1>Welcome to Our Convection Microwave Rental Service</h1>
            <p>Explore top-quality microwaves for your cooking needs!</p>
        </div>
    </section>

    <!-- Card Section -->
    <section class="card-section">
        <!-- Card 1 -->
      
        <!-- Card 2 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc2.avif" class="card-img-top img-fluid" alt="Family Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Family Microwave (30 Litre)</h5>
                    <p class="card-text">Ideal for families with versatile cooking options.</p>
                    <p class="fw-bold text-success">Rent: ₹500/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Family Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Family+Microwave+%2830+Litre%29&description=Ideal+for+families+with+versatile+cooking+options.&price=500'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc3.avif" class="card-img-top img-fluid" alt="Advanced Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Advanced Microwave (40 Litre)</h5>
                    <p class="card-text">Large capacity with premium features.</p>
                    <p class="fw-bold text-success">Rent: ₹800/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Advanced Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Advanced+Microwave+%2840+Litre%29&description=Large+capacity+with+premium+features.&price=800'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>


		   <!-- Card 1 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc4.avif" class="card-img-top img-fluid" alt="Compact Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Compact Microwave (20 Litre)</h5>
                    <p class="card-text">Perfect for small kitchens and quick meals.</p>
                    <p class="fw-bold text-success">Rent: ₹300/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Compact Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Compact+Microwave+%2820+Litre%29&description=Perfect+for+small+kitchens+and+quick+meals.&price=300'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc5.avif" class="card-img-top img-fluid" alt="Family Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Family Microwave (30 Litre)</h5>
                    <p class="card-text">Ideal for families with versatile cooking options.</p>
                    <p class="fw-bold text-success">Rent: ₹500/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Family Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Family+Microwave+%2830+Litre%29&description=Ideal+for+families+with+versatile+cooking+options.&price=500'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc6.avif" class="card-img-top img-fluid" alt="Advanced Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Advanced Microwave (40 Litre)</h5>
                    <p class="card-text">Large capacity with premium features.</p>
                    <p class="fw-bold text-success">Rent: ₹800/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Advanced Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Advanced+Microwave+%2840+Litre%29&description=Large+capacity+with+premium+features.&price=800'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>
        
           <!-- Card 1 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc7.avif" class="card-img-top img-fluid" alt="Compact Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Compact Microwave (20 Litre)</h5>
                    <p class="card-text">Perfect for small kitchens and quick meals.</p>
                    <p class="fw-bold text-success">Rent: ₹300/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Compact Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Compact+Microwave+%2820+Litre%29&description=Perfect+for+small+kitchens+and+quick+meals.&price=300'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc8.avif" class="card-img-top img-fluid" alt="Family Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Family Microwave (30 Litre)</h5>
                    <p class="card-text">Ideal for families with versatile cooking options.</p>
                    <p class="fw-bold text-success">Rent: ₹500/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Family Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Family+Microwave+%2830+Litre%29&description=Ideal+for+families+with+versatile+cooking+options.&price=500'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/mc9.avif" class="card-img-top img-fluid" alt="Advanced Microwave">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Advanced Microwave (40 Litre)</h5>
                    <p class="card-text">Large capacity with premium features.</p>
                    <p class="fw-bold text-success">Rent: ₹800/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Advanced Microwave"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Advanced+Microwave+%2840+Litre%29&description=Large+capacity+with+premium+features.&price=800'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>
    </section>

</body>
</html>
