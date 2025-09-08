<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Store Details</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f7fc;
            margin: 0;
            padding: 0;
            color: #333;
        }

        h1 {
            font-size: 2.5rem;
            color: #4CAF50;
            text-align: center;
            margin-top: 30px;
        }

        p {
            font-size: 1.1rem;
            line-height: 1.6;
            text-align: center;
            margin-top: 10px;
            color: #555;
        }

        .store-images {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 20px;
        }

        .store-images img {
            width: 250px;
            height: 150px;
            object-fit: cover;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .rating {
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.2rem;
            margin-top: 15px;
        }

        .rating i {
            color: #ffbb33;
            margin-right: 3px;
        }

        .not-found {
            text-align: center;
            margin-top: 50px;
        }

        .not-found h1 {
            font-size: 2rem;
            color: #f44336;
        }

        .not-found p {
            font-size: 1.2rem;
            color: #777;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-top: 50px;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            String store = request.getParameter("store");
            if ("baner".equals(store)) {
        %>
            <h1>Baner MojoStore</h1>
            <p>Sk Business Bay, Sr No. 17/8, at Baewadi, Pune 411045</p>
            <p>Rating: 4.8</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/p11.jpg" alt="Baner Image 1">
                <img src="<%= request.getContextPath() %>/images/p22.jpg" alt="Baner Image 2">
                <img src="<%= request.getContextPath() %>/images/p33.jpg" alt="Baner Image 3">
            </div>
            
        <%
            } else if ("karve".equals(store)) {
        %>
            <h1>Karve Nagar</h1>
            <p>Shop No. 3, Shivalik Society located on Karve Road, opposite University Road, Karve Nagar, Pune, Maharashtra.</p>
            <p>Rating: 5.0</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/m1.jpg" alt="Karve Image 1">
                <img src="<%= request.getContextPath() %>/images/m2.jpg" alt="Karve Image 2">
                <img src="<%= request.getContextPath() %>/images/m3.jpg" alt="Karve Image 3">
            </div>
          
        <%
            } else if ("wakad".equals(store)) {
        %>
            <h1>Wakad MojoStore</h1>
            <p>SN 1 to 4, Ozone Spring Survey No 240/1, Wakad, Pune, Maharashtra 411057.</p>
            <p>Rating: 3.9</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/b111.jpg" alt="Wakad Image 1">
                <img src="<%= request.getContextPath() %>/images/b222.jpg" alt="Wakad Image 2">
                <img src="<%= request.getContextPath() %>/images/b333.jpg" alt="Wakad Image 3">
            </div>
           
        <%
            } else if ("bandra".equals(store)) {
        %>
            <h1>Bandra MojoStore</h1>
            <p>Linking Road, Near KFC, Bandra West, Mumbai, Maharashtra 400050.</p>
            <p>Rating: 4.8</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/p11.jpg" alt="Bandra Image 1">
                <img src="<%= request.getContextPath() %>/images/p22.jpg" alt="Bandra Image 2">
                <img src="<%= request.getContextPath() %>/images/p33.jpg" alt="Bandra Image 3">
            </div>
          
        <%
            } else if ("andheri".equals(store)) {
        %>
            <h1>Andheri MojoStore</h1>
            <p>Ground Floor, New Shanti Building, Andheri West, Mumbai, Maharashtra 400058.</p>
            <p>Rating: 5.0</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/m1.jpg" alt="Andheri Image 1">
                <img src="<%= request.getContextPath() %>/images/m2.jpg" alt="Andheri Image 2">
                <img src="<%= request.getContextPath() %>/images/m3.jpg" alt="Andheri Image 3">
            </div>
           
        <%
            } else if ("thane".equals(store)) {
        %>
            <h1>Thane MojoStore</h1>
            <p>Shop No. 101, First Floor, Venus Plaza, Thane West, Mumbai, Maharashtra 400601.</p>
            <p>Rating: 3.9</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/b111.jpg" alt="Thane Image 1">
                <img src="<%= request.getContextPath() %>/images/b222.jpg" alt="Thane Image 2">
                <img src="<%= request.getContextPath() %>/images/b333.jpg" alt="Thane Image 3">
            </div>
        
        <%
            } else if ("jayanagar".equals(store)) {
        %>
            <h1>Jayanagar MojoStore</h1>
            <p>Jayanagar 4th Block, Bangalore, Karnataka 560011.</p>
            <p>Rating: 4.7</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/m1.jpg" alt="Jayanagar Image 1">
                <img src="<%= request.getContextPath() %>/images/m2.jpg" alt="Jayanagar Image 2">
                <img src="<%= request.getContextPath() %>/images/m3.jpg" alt="Jayanagar Image 3">
            </div>
           
        <%
            } else if ("koramangala".equals(store)) {
        %>
            <h1>Koramangala MojoStore</h1>
            <p>Koramangala 1st Block, Bangalore, Karnataka 560034.</p>
            <p>Rating: 4.9</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/b111.jpg" alt="Koramangala Image 1">
                <img src="<%= request.getContextPath() %>/images/b222.jpg" alt="Koramangala Image 2">
                <img src="<%= request.getContextPath() %>/images/b333.jpg" alt="Koramangala Image 3">
            </div>
         
        <%
            } else if ("whitefield".equals(store)) {
        %>
            <h1>Whitefield MojoStore</h1>
            <p>Whitefield Main Road, Bangalore, Karnataka 560066.</p>
            <p>Rating: 5.0</p>
            <div class="store-images">
                <img src="<%= request.getContextPath() %>/images/p11.jpg" alt="Whitefield Image 1">
                <img src="<%= request.getContextPath() %>/images/p22.jpg" alt="Whitefield Image 2">
                <img src="<%= request.getContextPath() %>/images/p33.jpg" alt="Whitefield Image 3">
            </div>
          
        <%
            } else {
        %>
            <div class="not-found">
                <h1>Store Not Found</h1>
                <p>Please check the link or contact support for more information.</p>
            </div>
        <%
            }
        %>
    </div>
</body>
</html>
