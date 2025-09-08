<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Classic Wardrobe Rental</title>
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
            <h1>Welcome to Our Classic Wardrobe Rental Service</h1>
            <p>Explore a range of stylish wardrobes available for rent!</p>
        </div>
    </section>

    <!-- Card Section -->
    <section class="card-section">
        <!-- Card 1 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd11.avif" class="card-img-top img-fluid" alt="Single Door Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Single Door Wardrobe</h5>
                    <p class="card-text">Compact wardrobe for limited space.</p>
                    <p class="fw-bold text-success">Rent: ₹450/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Single Door Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Single+Door+Wardrobe&description=Compact+wardrobe+for+limited+space.&price=450'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd222.avif" class="card-img-top img-fluid" alt="Double Door Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Double Door Wardrobe</h5>
                    <p class="card-text">Stylish and spacious wardrobe for medium-sized rooms.</p>
                    <p class="fw-bold text-success">Rent: ₹700/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Double Door Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Double+Door+Wardrobe&description=Stylish+and+spacious+wardrobe+for+medium-sized+rooms.&price=700'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd3.avif" class="card-img-top img-fluid" alt="Sliding Door Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Sliding Door Wardrobe</h5>
                    <p class="card-text">Modern wardrobe with sliding doors and ample storage.</p>
                    <p class="fw-bold text-success">Rent: ₹1,200/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Sliding Door Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Sliding+Door+Wardrobe&description=Modern+wardrobe+with+sliding+doors+and+ample+storage.&price=1200'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 4 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd4.avif" class="card-img-top img-fluid" alt="Three Door Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Three Door Wardrobe</h5>
                    <p class="card-text">Elegant wardrobe with separate compartments.</p>
                    <p class="fw-bold text-success">Rent: ₹1,500/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Three Door Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Three+Door+Wardrobe&description=Elegant+wardrobe+with+separate+compartments.&price=1500'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 5 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd5.avif" class="card-img-top img-fluid" alt="Corner Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Corner Wardrobe</h5>
                    <p class="card-text">Space-saving wardrobe for corner placement.</p>
                    <p class="fw-bold text-success">Rent: ₹1,000/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Corner Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Corner+Wardrobe&description=Space-saving+wardrobe+for+corner+placement.&price=1000'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 7 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd7.avif" class="card-img-top img-fluid" alt="Luxury Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Luxury Wardrobe</h5>
                    <p class="card-text">Premium wardrobe with high-end finish and features.</p>
                    <p class="fw-bold text-success">Rent: ₹2,000/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Luxury Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Luxury+Wardrobe&description=Premium+wardrobe+with+high-end+finish+and+features.&price=2000'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>
                <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd8.avif" class="card-img-top img-fluid" alt="Single Door Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Single Door Wardrobe</h5>
                    <p class="card-text">Compact wardrobe for limited space.</p>
                    <p class="fw-bold text-success">Rent: ₹450/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Single Door Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Single+Door+Wardrobe&description=Compact+wardrobe+for+limited+space.&price=450'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

        <!-- Card 8 -->
        <div class="col-12 col-md-4 col-lg-4 mt-5">
            <div class="card h-100 mb-4">
                <img src="${pageContext.request.contextPath}/images/wd10.avif" class="card-img-top img-fluid" alt="Double Door Wardrobe">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">Double Door Wardrobe</h5>
                    <p class="card-text">Stylish and spacious wardrobe for medium-sized rooms.</p>
                    <p class="fw-bold text-success">Rent: ₹700/mo</p>
                    <button class="btn btn-primary mt-auto" aria-label="Rent Double Door Wardrobe"
                        onclick="location.href='${pageContext.request.contextPath}/rent.jsp?name=Double+Door+Wardrobe&description=Stylish+and+spacious+wardrobe+for+medium-sized+rooms.&price=700'">
                        Rent Now
                    </button>
                </div>
            </div>
        </div>

      

    </section>

</body>
</html>
