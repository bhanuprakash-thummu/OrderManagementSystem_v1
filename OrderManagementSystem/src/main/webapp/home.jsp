<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mellino</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    /* Body background stays same */
    body {
        background-image: url("Home.png");
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        min-height: 210vh;
    }

    /* CLASSIC LUXURY NAVBAR */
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

</style>



</head>
<body>
<div class="navbar">
<div class="nav-links">
    <a href="#" class="active" >Home</a>
    <a href="menu.jsp" >Menu</a>
    <a href="contact.jsp">Contact</a>
</div>
</div>

</body>
</html>
