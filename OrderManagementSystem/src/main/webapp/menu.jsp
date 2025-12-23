<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products Menu</title>

    <style>
    	h2{
    	align-content: center;
    	margin: 70px;
    	}
    
    	.navbar {
        width: 100%;
        padding: 20px 0;
      
        position: fixed;
        top: 0;
        left: 0;
        display: flex;
        justify-content: center;  /* Center nav */
      
        z-index: 99;
    }

    /* Nav container */
    .nav-links {
        display: flex;
        gap: 40px;  /* Spacing between links */
    }

    /* Rich-style links */
    .nav-links a {
        text-decoration: none;
        color: #2a2a2a;
        font-size: 20px;
        font-weight: 500;
        letter-spacing: 1px;
        position: relative;
        padding-bottom: 6px;
        transition: 0.35s ease;
    }

    /* Gold underline animation */
    .nav-links a::after {
        content: "";
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 0%;
        height: 3px;
        background: #d4a017; /* Classic Gold */
        border-radius: 50px;
        transition: 0.35s ease;
    }

    .nav-links a:hover::after {
        width: 60%;  /* Thick gold line under text */
    }

    .nav-links a:hover {
        color: #d4a017;
    }
    	
    	 body {
        background-color: #B5F5E2; /* Page background color */
        font-family: Arial, sans-serif;
    }
    
        .product-container {
            display: flex;
            justify-content: space-around;
            margin-top: 30px;
        }
        .product-card {
            width: 220px;
            padding: 15px;
            border-radius: 10px;
            text-align: center;
            background: #f8f8f8;
            box-shadow: 0 0 10px #ccc;
        }
        .product-card img {
            width: 200px;
            height: 180px;
            border-radius: 10px;
        }
        .pname { font-size: 18px; font-weight: bold; margin-top: 10px; }
        .price { font-size: 16px; margin-top: 5px; }
        .add-cart-btn {
            margin-top: 10px;
            padding: 8px 16px;
            background: green;
            color: white;
            border: none;
            font-size: 15px;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</head>
<body>



<div class="navbar">
<div class="nav-links">
    <a href="home.jsp"  >Home</a>
    <a href="menu.jsp" >Menu</a>
    <a href="contact.jsp">Contact</a>
</div>
</div>

<h2 align="center">Menu Items</h2>

<div class="product-container">

    <!-- Product 1 -->
    <div class="product-card">
        <img src="${pageContext.request.contextPath}/images/chocolate_waffle.jpg" alt="">
        <div class="pname">Chocolate Waffle</div>
        <div class="price">₹120</div>

        <form action="${pageContext.request.contextPath}/addToCart" method="post">
            <input type="hidden" name="id" value="1">
            <input type="hidden" name="name" value="Chocolate Waffle">
            <input type="hidden" name="price" value="120">
            <input type="hidden" name="imageUrl" value="images/chocolate_waffle.jpg">
            <button class="add-cart-btn">Add to Cart</button>
        </form>
    </div>

    <!-- Product 2 -->
    <div class="product-card">
        <img src="${pageContext.request.contextPath}/images/strawberry_waffle.jpg" alt="">
        <div class="pname">Strawberry Waffle</div>
        <div class="price">₹130</div>

        <form action="${pageContext.request.contextPath}/addToCart" method="post">
            <input type="hidden" name="id" value="2">
            <input type="hidden" name="name" value="Strawberry Waffle">
            <input type="hidden" name="price" value="140">
            <input type="hidden" name="imageUrl" value="images/strawberry_waffle.jpg">
            <button class="add-cart-btn">Add to Cart</button>
        </form>
    </div>

    <!-- Product 3 -->
    <div class="product-card">
        <img src="${pageContext.request.contextPath}/images/vanillaicecream.jpg" alt="">
        <div class="pname">Vanilla Ice Cream</div>
        <div class="price">₹150</div>

        <form action="${pageContext.request.contextPath}/addToCart" method="post">
            <input type="hidden" name="id" value="4">
            <input type="hidden" name="name" value="Vanilla Ice Cream">
            <input type="hidden" name="price" value="150">
            <input type="hidden" name="imageUrl" value="images/vanillaicecream.jpg">
            <button class="add-cart-btn">Add to Cart</button>
        </form>
    </div>
    

    <!-- Product 4 -->
    <div class="product-card">
        <img src="${pageContext.request.contextPath}/images/chocolateshake.jpg" alt="">
        <div class="pname">Chocolate Shake</div>
        <div class="price">₹140</div>

        <form action="${pageContext.request.contextPath}/addToCart" method="post">
            <input type="hidden" name="id" value="3">
            <input type="hidden" name="name" value="Chocolate Shake">
            <input type="hidden" name="price" value="200">
            <input type="hidden" name="imageUrl" value="images/chocolateshake.jpg">
            <button class="add-cart-btn">Add to Cart</button>
        </form>
    </div>

</div>

</body>
</html>