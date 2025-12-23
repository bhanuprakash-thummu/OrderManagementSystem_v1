<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mellino</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    /* Body background stays same */
    body {
        background-image: url("contact.png");
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        min-height: 100vh;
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
    .icons {
    position: fixed; /* Fix at bottom */
    bottom: 20px;    /* Distance from bottom */
    left: 67.5%;       /* Center horizontally */
    transform: translateX(-50%);
    display: flex;
    gap: 25px;       /* Space between icons */
    background: rgba(255, 255, 255, 0.1); /* optional translucent background */
    padding: 10px 20px;
      /* Rounded pill shape */
    backdrop-filter: blur(10px); /* Frosted glass effect */
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    z-index: 1000;   /* Stay on top */
}

.icons a {
    color: black;       /* Icon color */
    font-size: 24px;
    transition: transform 0.3s, color 0.3s;
}

.icons a:hover {
    color: #e56a00;       /* Hover color */
    transform: scale(1.3); /* Grow on hover */
}

</style>



</head>
<body>
<div class="navbar">
<div class="nav-links">
    <a href="home.jsp"  >Home</a>
    <a href="menu.jsp" >Menu</a>
    <a href="contact.jsp" class="active">Contact</a>
</div>
</div>

<div class="icons">
<a href=""><i class="fa-brands fa-instagram"></i></a>
<a href=""><i class="fa-brands fa-youtube"></i></a>
<a href=""><i class="fa-brands fa-whatsapp"></i></a>
</div>
</body>
</html>
