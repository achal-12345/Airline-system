<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>

<%@ page session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="abcdemo.Item" %> <!-- Adjust the package according to where your Item class is -->


<%

    if(request.getMethod().equals("POST")) {
        String itemName = request.getParameter("itemName");
        int itemPrice = Integer.parseInt(request.getParameter("itemPrice"));
        
        // Retrieve the cart from the session or create a new one
        List<Item> cart = (List<Item>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }
        
        // Add the item to the cart
        cart.add(new Item(itemName, itemPrice));
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HomeHaven </title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
    <!-- Custom CSS -->
       <link rel="stylesheet" href="styles.css">
	<style>
	.abc{
	margin-left:-500px;
	}
	.abcd{
	margin-left:-700px;
	}
	</style>
	
</head>
<body   style=" background: linear-gradient(to right, red, orange,red);">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light shadow-sm" style="background: linear-gradient(to right, #ff0000, #ffa500);">
        <div class="container">
            <!-- Brand -->
            <a class="navbar-brand text-dark" href="#">Home <span class="text-white">Haven</span></a>
            <!-- Toggler -->
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <!-- Navbar Content -->
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <!-- City Dropdown -->
                    <li class="nav-item dropdown me-3">
                        <a class="nav-link dropdown-toggle" href="#" id="cityDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            City
                        </a>
                        <ul class="dropdown-menu" aria-labelledby="cityDropdown">
                            <li><a class="dropdown-item" href="pune.jsp" data-city="Pune">Pune</a></li>
                            <li><a class="dropdown-item" href="mumbai.jsp" data-city="Mumbai">Mumbai</a></li>
                            <li><a class="dropdown-item" href="bangalore.jsp" data-city="Bangalore">Bangalore</a></li>
                        </ul>
                    </li>
                    <!-- Cart -->
                    <li class="nav-item abc">
                        <a class="nav-link" href="cart.jsp">
                            <i class="fas fa-shopping-cart"></i> Cart (<span id="cart-count">
                                <%= session.getAttribute("cart") != null ? ((List<Item>)session.getAttribute("cart")).size() : 0 %>
                            </span>)
                        </a>
                    </li>
                    <!-- Order Button -->
                    <li class="nav-item abcd">
                        <a class="btn btn-primary me-3" href="orders.jsp">Order</a>
                    </li>
                    <!-- Login/Logout -->
                    <li class="nav-item abc">
                        <c:choose>
                            <c:when test="${not empty sessionScope.adminName}">
                                <!-- Admin Logged In -->
                                <span class="nav-link">Welcome, ${sessionScope.adminName}</span>
                                <a class="btn btn-danger me-2" href="logoutAdmin.jsp">Logout Admin</a>
                            </c:when>
                            <c:when test="${not empty sessionScope.userName}">
                                <!-- User Logged In -->
                                <span class="nav-link">Welcome, ${sessionScope.userName}</span>
                                <a class="btn btn-danger me-2" href="logout.jsp">Logout</a>
                            </c:when>
                            <c:otherwise>
                                <!-- Not Logged In -->
                                <a class="btn btn-danger me-2" href="LoginSignupServlet">Login User</a>
                            </c:otherwise>
                        </c:choose>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    
<section class="referral-banner mt-4" 
         style="background-image: url("/images/t1.avif"   text-decoration: none; color: inherit;"); 
                background-size: cover; 
                background-position: center; 
                ">
    <div class="container d-flex align-items-center justify-content-center h-100">
        <div class="referral-banner text-center">
            <h1 class="text-dark">Join our referral program!</h1>
            <p class="text-dark">Earn rewards by referring your friends.</p>
           <a href="<%= request.getContextPath() %>/ReferralServlet" class="btn btn-primary">Learn More</a>
		
        </div>
    </div>
</section>

  
    
<section >
<!-- Categories Section -->
<div class="container">
    <h2 class="text-center mb-4">Rent Furniture & Appliances</h2>
    <div class="row categories g-4">
        <!-- Category Card -->
        <div class="col-sm-6 col-md-4">
            <a href="${pageContext.request.contextPath}/chair.jsp" style="text-decoration: none; color: inherit;">
                <div class="card">
                    <img src="${pageContext.request.contextPath}/images/c8.avif" class="card-img-top" alt="Packages" >
                    <div class="card-body">
                        <h4 class="card-text text-success">Chair</h4>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-md-4">
            <a href="${pageContext.request.contextPath}/tv.jsp"style=" text-decoration: none; color: inherit;">
                <div class="card">
                    <img src="${pageContext.request.contextPath}/images/t1.avif" class="card-img-top" alt="Furniture">
                    <div class="card-body">
                         <h4 class="card-text text-success">Smart TV</h4>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-md-4">
            <a href="${pageContext.request.contextPath}/bed.jsp" style="text-decoration: none; color: inherit;">
                <div class="card">
                    <img src="${pageContext.request.contextPath}/images/b12.avif" class="card-img-top" alt="Appliances">
                    <div class="card-body">
                     
                         <h4 class="card-text text-success">Bed</h4>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-md-4">
            <a href="${pageContext.request.contextPath}/water.jsp" style="text-decoration: none; color: inherit;">
                <div class="card">
                    <img src="${pageContext.request.contextPath}/images/p1.avif" class="card-img-top" alt="Electronics">
                    <div class="card-body">
                      <h4 class="card-text text-success">Water Purifier</h4>
                      
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-md-4">
            <a href="${pageContext.request.contextPath}/study.jsp" style="text-decoration: none; color: inherit;">
                <div class="card">
                    <img src="${pageContext.request.contextPath}/images/RFA522avif.avif" class="card-img-top" alt="Study Table">
                    <div class="card-body">
                          <h4 class="card-text text-success">Study Table</h4>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-sm-6 col-md-4">
            <a href="${pageContext.request.contextPath}/washing.jsp" style="text-decoration: none; color: inherit;">
                <div class="card">
                    <img src="${pageContext.request.contextPath}/images/RFA5.avif" class="card-img-top" alt="Washing Machine" >
                    <div class="card-body">
                      
                           <h4 class="card-text text-success">Washing Machine</h4>
                    </div>
                </div>
            </a>
        </div>
    </div>
</div>

</section>
    <!-- You'll love to
take these home-->
<div class="container my-5"  >
    <h2 class="text-center">You'll love to take these home</h2>
    <div id="productCarousel" class="carousel slide" data-bs-ride="carousel">
        <!-- Indicators -->
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#productCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
            <button type="button" data-bs-target="#productCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
            <button type="button" data-bs-target="#productCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
        </div>
        
        
        

<section class="features-section"   style=" background: linear-gradient(115deg, red, orange);">
  <div class="container">
    <h2>There's more <span>to renting</span></h2>
    <div class="row">
      <div class="col-md-4 col-sm-6" >
        <div class="feature-card">
        <img src="" alt="Finest Quality">

      <h5>Finest-quality products</h5>
          <p>Quality matters to you, and us! That's why we do a strict quality-check for every product.</p>
        </div>
      </div>
      <div class="col-md-4 col-sm-6" >
        <div class="feature-card">
  <i class="fas fa-truck-moving fa-3x"></i>
  <h5>Free relocation</h5>
  <p>Changing your house or even your city? We'll relocate your rented products for free as well as a strict quality-check.</p>
</div>
      </div>
      <div class="col-md-4 col-sm-6"  >
        <div class="feature-card">
          <img src="" alt="Free Maintenance">
          <h5>Free maintenance</h5>
          <p>Keeping your rented products in a spick and span condition is on us, so you can sit back and relax.</p>
        </div>
      </div>
      <div class="col-md-4 col-sm-6"  >
        <div class="feature-card">
          <img src="" alt="Cancel Anytime" style="height=20px">
          <h5>Cancel anytime</h5>
          <p>Pay only for the time you use the product and close your subscription without any hassle.</p>
        </div>
      </div>
      <div class="col-md-4 col-sm-6"  >
        <div class="feature-card">
          <img src="" alt="Easy Return">
          <h5>Easy return on delivery</h5>
          <p>If you don't like the product on delivery, you can return it right away—no questions asked.</p>
        </div>
      </div>
      <div class="col-md-4 col-sm-6"  >
        <div class="feature-card">
  <i class="fas fa-sync-alt fa-3x"></i>
  <h5>Keep upgrading</h5>
  <p>Bored of the same product? Upgrade to try another, newer design and enjoy the change! you can return it right away—no questions asked.</p>
</div>
      </div>
    </div>
    <a href="#" class="know-more">KNOW MORE</a>
  </div>
</section>

        <div class=" container-fluid m-5">
    <!-- Slide 1 -->
    <div class="row">
    
     <div class="col-md-3" >
                <a href="${pageContext.request.contextPath}/Fridge.jsp" style="text-decoration: none; color: inherit;">
                    <div class="card">
                        <img src="${pageContext.request.contextPath}/images/ci1.avif" class="card-img-top" alt="Single Door Fridge" >
                        <div class="card-body">
                            <h5 class="card-title">Single Door Fridge (190 Litre)</h5>
                            <p>Rent: ₹586/mo</p>
                        </div>
                    </div>
                </a>
            </div>

            <!-- Washing Machine Card -->
           
          

            <!-- Office Chair Card -->
            <div class="col-md-3">
                <a href="${pageContext.request.contextPath}/chair.jsp" style="text-decoration: none; color: inherit;">
                    <div class="card">
                        <img src="${pageContext.request.contextPath}/images/ci4.avif" class="card-img-top" alt="Office Chair">
                        <div class="card-body">
                            <h5 class="card-title">Morris Office Chair</h5>
                            <p>Rent: ₹185/mo</p>
                        </div>
                    </div>
                </a>
            </div>
          <!-- Microwave Card -->
            <div class="col-md-3">
                <a href="${pageContext.request.contextPath}/microwave.jsp" style="text-decoration: none; color: inherit;">
                    <div class="card">
                        <img src="${pageContext.request.contextPath}/images/ci10.avif" class="card-img-top" alt="Microwave"  >
                        <div class="card-body">
                            <h5 class="card-title">Convection Microwave</h5>
                            <p>Rent: ₹456/mo</p>
                        </div>
                    </div>
                </a>
            </div>

            <!-- Wardrobe Card -->
            <div class="col-md-3">
                <a href="${pageContext.request.contextPath}/wardrobe.jsp" style="text-decoration: none; color: inherit;" >
                    <div class="card">
                        <img src="${pageContext.request.contextPath}/images/ci111.avif" class="card-img-top" alt="Wardrobe"  >
                        <div class="card-body">
                            <h5 class="card-title">Classic Wardrobe</h5>
                            <p>Rent: ₹756/mo</p>
                        </div>
                    </div>
                </a>
            </div>
    </div>
   
</div>
        


  <button class="view" style=" padding: 10px 20px;
      font-size: 16px;
      font-weight: bold;
      color: white;
      background-color: #007bff;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      transition: background-color 0.3s ease, transform 0.2s ease;
      margin-left:40%;" onclick="redirectToPage()">View More</button>




<script>
    // Function to handle button click event
    function displayNumber() {
        var mobileNumber = document.getElementById('mobileInput').value;
        if (mobileNumber) {
            alert("Sending message to: " + mobileNumber);
        } else {
            alert("Please enter a mobile number.");
        }
    }
</script>

<footer class="footer  py-5" >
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
        <p>&copy; 2025 HomeHaven . All rights reserved.</p>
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

<!-- Include Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

<script src="script.js"></script>
  <!-- JavaScript for Cart Management -->
   <script>
    // Function to add item to the cart
    function addToCart(itemName, itemPrice) {
        // Add item to session storage cart
        let cart = JSON.parse(sessionStorage.getItem('cart')) || [];
        cart.push({ name: itemName, price: itemPrice });
        sessionStorage.setItem('cart', JSON.stringify(cart));

        // Send a request to add the item to the server-side cart
        fetch('addToCart.jsp?name=' + encodeURIComponent(itemName))
            .then(response => response.text())
            .then(data => {
                console.log("Item added to cart on the server.");
                // Update the cart count dynamically from the server
                updateCartCount();
            })
            .catch(error => console.error('Error:', error));
    }

    // Function to update the cart count
    function updateCartCount() {
        // Update count from session storage
        let cart = JSON.parse(sessionStorage.getItem('cart')) || [];
        document.getElementById('cart-count').textContent = cart.length;

        // Fetch updated count from the server-side cart
        fetch('getCartCount.jsp')
            .then(response => response.text())
            .then(cartCount => {
                document.getElementById('cart-count').textContent = cartCount;
            })
            .catch(error => console.error('Error updating cart count:', error));
    }

    // Update cart count on page load
    window.onload = function() {
        updateCartCount();
    };
</script>
 <script>
 document.addEventListener("DOMContentLoaded", function () {
	    fetch("getCartCount.jsp")
	        .then(response => {
	            console.log("Response Status:", response.status); // Check HTTP status
	            return response.text();
	        })
	        .then(count => {
	            console.log("Fetched Count:", count); // Log count
	            document.getElementById("cart-count").textContent = count.trim();
	        })
	        .catch(err => console.error("Error fetching cart count:", err));
	});

    </script>
    
<script>
    function redirectToReferral() {
        window.location.href = 'referral-info.jsp'; // Replace with your actual page URL
    }
    function redirectToPage() {
        window.location.href = "create_card.jsp";
      }
</script>
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
   