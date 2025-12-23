<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmed</title>

<style>
    body {
        background-color: #fff7e1;
        font-family: Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .container {
        text-align: center;
        background: white;
        padding: 40px;
        border-radius: 15px;
        width: 60%;
        box-shadow: 0 4px 18px rgba(0,0,0,0.2);
    }

    .title {
        font-size: 32px;
        color: #ff7b00;
        font-weight: bold;
        margin-bottom: 20px;
    }

    .order-box {
        display: inline-block;
        padding: 20px 40px;
        border: 3px solid #ff7b00;
        border-radius: 12px;
        background: #ffe1b0;
        font-size: 40px;
        font-weight: bold;
        color: #d45f00;
        margin-top: 20px;
        box-shadow: 0 0 12px rgba(255,123,0,0.7);
    }

    p {
        font-size: 20px;
        color: #444;
        margin-top: 15px;
    }

    .btn {
        margin-top: 35px;
        padding: 14px 35px;
        background: #ff7b00;
        color: white;
        border-radius: 30px;
        text-decoration: none;
        font-size: 18px;
        transition: 0.3s ease;
    }

    .btn:hover {
        background: #e56a00;
    }
</style>

</head>
<body>

<div class="container">

    <div class="title">🎉 Order Placed Successfully!</div>

    <p>Your order has been confirmed. Thank you for choosing us!</p>

    <!-- BIG ORDER NUMBER BOX -->
    <div class="order-box">
        #${orderId}
    </div>

    <p>You can use this Order Number for tracking and reference.</p>

    <a href="menu.jsp" class="btn">Back to Menu</a>

</div>

</body>
</html>
