<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>

<style>
    body {
        background-color: #fff7e1;
        font-family: Arial, sans-serif;
    }

    h2 {
        text-align: center;
        margin-top: 25px;
        color: #333;
        font-size: 28px;
    }

    table {
        width: 85%;
        margin: 30px auto;
        border-collapse: collapse;
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 0 10px rgba(0,0,0,0.15);
    }

    th, td {
        padding: 14px;
        border-bottom: 1px solid #ddd;
        text-align: center;
        font-size: 18px;
    }

    th {
        background-color: #ff7b00;
        color: white;
        font-weight: bold;
    }

    tr:last-child td {
        border-bottom: none;
    }

    img {
        width: 85px;
        height: 85px;
        object-fit: cover;
        border-radius: 6px;
    }

    .total-row {
        font-weight: bold;
        background: #ffe1b0;
    }

    .remove-btn {
        padding: 6px 12px;
        background: red;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.3s ease;
    }

    .remove-btn:hover {
        background: darkred;
    }

    .action-btn {
        padding: 14px 30px;
        background: #ff7b00;
        color: white;
        border: none;
        border-radius: 30px;
        font-size: 18px;
        cursor: pointer;
        text-decoration: none;
        transition: 0.3s ease;
    }

    .action-btn:hover {
        background: #e56a00;
    }

    .btn-row {
        width: 85%;
        margin: 25px auto;
        display: flex;
        justify-content: space-between;
    }
</style>
</head>
<body>

<h2>🛒 Your Cart Items</h2>

<c:if test="${empty sessionScope.cartItems}">
    <h2 style="text-align:center; color:red;">Your Cart is Empty!</h2>
</c:if>

<c:if test="${not empty sessionScope.cartItems}">

<table>
    <tr>
        <th>Image</th>
        <th>Name</th>
        <th>Price</th>
        <th>Quantity</th>
        <th>Total</th>
        <th>Remove</th>
    </tr>

    <c:set var="grandTotal" value="0" />

    <c:forEach var="item" items="${sessionScope.cartItems}">
        <c:set var="itemTotal" value="${item.price * item.quantity}" />
        <c:set var="grandTotal" value="${grandTotal + itemTotal}" />

        <tr>
            <td><img src="${pageContext.request.contextPath}/${item.imageUrl}"></td>
            <td>${item.name}</td>
            <td>₹${item.price}</td>
            <td>${item.quantity}</td>
            <td>₹${itemTotal}</td>
            <td>
                <!-- Separate remove form per item -->
                <form action="removeFromCart" method="post" style="margin:0;">
                    <input type="hidden" name="productId" value="${item.id}">
                    <button type="submit" class="remove-btn">Remove</button>
                </form>
            </td>
        </tr>
    </c:forEach>

    <tr class="total-row">
        <td colspan="4">Grand Total</td>
        <td colspan="2">₹${grandTotal}</td>
    </tr>
</table>

<!-- Checkout form (separate from remove buttons) -->
<form action="checkOut" method="post">
    <c:forEach var="item" items="${sessionScope.cartItems}">
        <input type="hidden" name="name" value="${item.name}">
        <input type="hidden" name="price" value="${item.price}">
        <input type="hidden" name="quantity" value="${item.quantity}">
    </c:forEach>

    <div class="btn-row">
        <a href="menu.jsp" class="action-btn">⬅ Back</a>
        <button type="submit" class="action-btn">Proceed ➜</button>
    </div>
</form>

</c:if>

</body>
</html>
