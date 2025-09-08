<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bangalore Experience Stores</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome for star icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="#">Home <span>Haven</span></a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <!-- City Dropdown -->
                <li class="nav-item dropdown me-3">
                    <a class="nav-link dropdown-toggle" href="#" id="cityDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        City
                    </a>
                    <ul class="dropdown-menu" aria-labelledby="cityDropdown">
                        <li><a class="dropdown-item" href="bangalore.jsp">Bangalore</a></li>
                        <li><a class="dropdown-item" href="mumbai.jsp">Mumbai</a></li>
                        <li><a class="dropdown-item" href="delhi.jsp">Delhi</a></li>
                    </ul>
                </li>
                <!-- Search Button -->
                <li class="nav-item me-3">
                    <button class="btn btn-outline-secondary ps-4 pe-4" data-bs-toggle="modal" data-bs-target="#searchModal">
                        Search for Products
                    </button>
                </li>
                <!-- Cart Link -->
                <li class="nav-item me-3">
                    <a class="nav-link" href="#">
                        <i class="fas fa-shopping-cart"></i> &nbsp;Cart
                    </a>
                </li>
                <!-- Login/Signup or Username -->
                <c:choose>
                    <c:when test="${not empty sessionScope.userName}">
                        <!-- Display username and Logout button if logged in -->
                        <li class="nav-item me-3">
                            <span class="nav-link">Welcome, ${sessionScope.userName}</span>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <!-- Display Login / Signup if not logged in -->
                        <li class="nav-item">
                            <a class="btn btn-danger" href="LoginSignupServlet">Login / Signup</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- Bangalore Experience Stores -->
<section class="experience-store">

<div class="container">
    <h2>Bangalore Rentomojo Experience Store</h2>
    <div class="row">
        <!-- Store Card 1 -->
        <div class="col-md-4">
            <a href="storeDetails.jsp?store=koramangala" class="card-link">
                <div class="card store-card">
                    <img src="${pageContext.request.contextPath}/images/pw.jpg" class="card-img-top" alt="Koramangala Store">
                    <div class="card-body">
                        <h5 class="card-title">Koramangala Store</h5>
                        <p class="card-text">123, 1st Main, Koramangala 4th Block, Bangalore, Karnataka 560034</p>
                        <div class="store-rating">
                            Rating: 4.9
                            <i class="fas fa-star"></i><i class="fas fa-star"></i>
                            <i class="fas fa-star"></i><i class="fas fa-star"></i>
                            <i class="fas fa-star-half-alt"></i>
                        </div>
                    </div>
                </div>
            </a>
        </div>
        
        <!-- Store Card 2 -->
        <div class="col-md-4">
            <a href="storeDetails.jsp?store=whitefield" class="card-link">
                <div class="card store-card">
                    <img src="${pageContext.request.contextPath}/images/mw.jpg" class="card-img-top" alt="Whitefield Store">
                    <div class="card-body">
                        <h5 class="card-title">Whitefield Store</h5>
                        <p class="card-text">456, ITPL Main Road, Whitefield, Bangalore, Karnataka 560066</p>
                        <div class="store-rating">
                            Rating: 5.0
                            <i class="fas fa-star"></i><i class="fas fa-star"></i>
                            <i class="fas fa-star"></i><i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                    </div>
                </div>
            </a>
        </div>

        <!-- Store Card 3 -->
        <div class="col-md-4">
            <a href="storeDetails.jsp?store=jayanagar" class="card-link">
                <div class="card store-card">
                    <img src="${pageContext.request.contextPath}/images/bw.jpg" class="card-img-top" alt="Jayanagar Store">
                    <div class="card-body">
                        <h5 class="card-title">Jayanagar Store</h5>
                        <p class="card-text">No. 789, 10th Main, 3rd Block Jayanagar, Bangalore, Karnataka 560011</p>
                        <div class="store-rating">
                            Rating: 4.7
                            <i class="fas fa-star"></i><i class="fas fa-star"></i>
                            <i class="fas fa-star"></i><i class="fas fa-star"></i>
                            <i class="fas fa-star-half-alt"></i>
                        </div>
                    </div>
                </div>
            </a>
        </div>
    </div>
    <a href="#" class="btn btn-link mt-4">VIEW YOUR NEAREST STORE <i class="fas fa-arrow-right"></i></a>
</div>

</section>

<!-- Footer -->]
<footer class="footer py-5">
    <!-- Footer content remains unchanged -->
</footer>

</body>
</html>
	