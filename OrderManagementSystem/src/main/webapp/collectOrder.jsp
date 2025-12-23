<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Completed</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f0f5f1;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: #ffffff;
        padding: 40px 50px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
        max-width: 500px;
    }

    .success-icon {
        font-size: 60px;
        color: #4CAF50;
        margin-bottom: 15px;
    }

    h1 {
        color: #2E7D32;
        margin-bottom: 10px;
    }

    p {
        font-size: 18px;
        color: #444;
        margin-bottom: 20px;
    }

    .btn-home {
        padding: 12px 25px;
        background: #4CAF50;
        color: white;
        text-decoration: none;
        font-size: 16px;
        border-radius: 8px;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn-home:hover {
        background: #3d8b40;
    }
</style>

</head>
<body>

<div class="container">
    
    <div class="success-icon">✔</div>

    <h1>Order #${orderId} Completed</h1>
    <p>Your order is ready! Please collect your order.</p>

    <a href="home.jsp" class="btn-home">Go Back to Home</a>

</div>

</body>
</html>
