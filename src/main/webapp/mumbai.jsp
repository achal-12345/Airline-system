<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mumbai</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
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
                <ul class="navbar-nav city ms-auto align-items-center">
                    <!-- City Dropdown -->
                    <li class="nav-item dropdown me-3">
                        <a class="dropdown-item" href="mumbai.jsp" data-city="Mumbai">Mumbai</a>
                    </li>
                  
                    <!-- Search Button -->
                    <li class="nav-item me-3">
                        <button class="btn search btn-outline-secondary ps-4 pe-4" data-bs-toggle="modal" data-bs-target="#searchModal">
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

   <section class="experience-store">
   
   <div class="container">
    <h2>Rentomojo Experience Store</h2>
    <div class="row">
        <!-- Store Card: Thane MojoStore -->
        <div class="col-md-4">
            <a href="storeDetails.jsp?store=thane" class="card-link">
                <div class="card store-card">
                    <img src="${pageContext.request.contextPath}/images/r3.avif" alt="Thane MojoStore">
                    <div class="card-body">
                        <h5>Thane MojoStore</h5>
                        <p>SN 15/1, Hiranandani Estate, Thane West, Mumbai 400607</p>
                        <div class="store-rating">
                            Rating: 3.9
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star-half-alt"></i>
                            <i class="far fa-star"></i>
                        </div>
                        <!-- Dynamic View More Button (Optional, can be removed) -->
                        <a href="storeDetails.jsp?store=thane" class="btn btn-primary mt-2">View more <i class="fas fa-arrow-right"></i></a>
                    </div>
                </div>
            </a>
        </div>

        <!-- Store Card: Bandra MojoStore -->
        <div class="col-md-4">
            <a href="storeDetails.jsp?store=bandra" class="card-link">
                <div class="card store-card">
                    <img src="${pageContext.request.contextPath}/images/r1.avif" alt="Bandra MojoStore">
                    <div class="card-body">
                        <h5>Bandra MojoStore</h5>
                        <p>Shop No. 5, Hill Road, Bandra West, Mumbai 400050</p>
                        <div class="store-rating">
                            Rating: 4.8
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star-half-alt"></i>
                        </div>
                        <!-- Dynamic View More Button (Optional, can be removed) -->
                        <a href="storeDetails.jsp?store=bandra" class="btn btn-primary mt-2">View more <i class="fas fa-arrow-right"></i></a>
                    </div>
                </div>
            </a>
        </div>

        <!-- Store Card: Andheri MojoStore -->
        <div class="col-md-4">
            <a href="storeDetails.jsp?store=andheri" class="card-link">
                <div class="card store-card">
                    <img src="${pageContext.request.contextPath}/images/r2.avif" alt="Andheri MojoStore">
                    <div class="card-body">
                        <h5>Andheri MojoStore</h5>
                        <p>Plot No. 12, Andheri East, Mumbai 400059</p>
                        <div class="store-rating">
                            Rating: 5
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <!-- Dynamic View More Button (Optional, can be removed) -->
                        <a href="storeDetails.jsp?store=andheri" class="btn btn-primary mt-2">View more <i class="fas fa-arrow-right"></i></a>
                    </div>
                </div>
            </a>
        </div>
    </div>
    <a href="#" class="nearest-store">VIEW YOUR NEAREST STORE <i class="fas fa-arrow-right"></i></a>
</div>
   
</section>
   

    <footer class="footer py-5">
        <div class="container">
            <div class="row">
                <div class="col-md-3">
                    <h6 class="fw-bold">HomeHaven</h6>
                    <ul class="list-unstyled">
                        <li><a href="#">About Us</a></li>
                        <li><a href="#">Culture</a></li>
                        <li><a href="#">Investors</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Contact</a></li>
                        <li><a href="#">Our Benefits</a></li>
                        <li><a href="#">Sitemap</a></li>
                        <li><a href="#">B2B - Rentomojo for Business</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h6 class="fw-bold">INFORMATION</h6>
                    <ul class="list-unstyled">
                        <li><a href="#">Blog</a></li>
                        <li><a href="#">Support Home</a></li>
                        <li><a href="#">Documents Required</a></li>
                        <li><a href="#">Annual Returns</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h6 class="fw-bold">POLICIES</h6>
                    <ul class="list-unstyled">
                        <li><a href="#">Shipping Policy</a></li>
                        <li><a href="#">Cancellation & Return</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">CSR Policy</a></li>
                        <li><a href="#">Rental Terms & Conditions</a></li>
                        <li><a href="#">Referral Terms & Conditions</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h6 class="fw-bold">NEED HELP?</h6>
                    <p><i class="fas fa-envelope"></i> <a href="mailto:jo@rentomojo.com">jo@rentomojo.com</a></p>
                    <h6 class="fw-bold">DOWNLOAD APP</h6>
                    <div>
                        <a href="#" class="mb-2"><i class="fab fa-google-play"></i> Google Play</a><br>
                        <a href="#"><i class="fab fa-app-store"></i> App Store</a>
                    </div>
                </div>
            </div>
            <div class="row mt-4">
                <div class="col-md-6">
                    <p>&copy; 2025 HomeHaven. All rights reserved.</p>
                </div>
                <div class="col-md-6 text-md-end">
                    <a href="#" class="me-3"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="me-3"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="me-3"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="me-3"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#"><i class="fab fa-youtube"></i></a>
                </div>
            </div>
        </div>
    </footer>
</body>
</html>
