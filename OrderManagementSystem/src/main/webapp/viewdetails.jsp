<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
      background-color: #B5F5E2;
        min-height: 100vh;
        margin: 0;
       
        backdrop-filter: blur(2px);
    }

    .header {
        text-align: center;
        padding: 20px;
        font-size: 36px;
        color: #4b2e16;
        font-weight: 600;
        text-shadow: 2px 2px #ffe9c5;
    }
    
    .nav {
        display: flex;
        justify-content: center;
        gap: 40px;
        font-size: 20px;
        margin: 35px;
    }

    .nav a {
        text-decoration: none;
        color: black;
        font-weight: bold;
        
        }

    .table-container {
        width: 90%;
        margin: auto;
        margin-top: 30px;
        background: rgba(255, 248, 240, 0.8);
        padding: 20px;
        border-radius: 15px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.2);
    }

    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 18px;
    }

    th {
        background: #4b2e16;
        color: #fff;
        padding: 12px;
        text-align: center;
        letter-spacing: 1px;
    }

    td {
        padding: 12px;
        text-align: center;
        color: #4b2e16;
        font-weight: 500;
        border-bottom: 1px solid #d1bfa3;
    }

    tr:hover {
        background: #ffe9c5;
        transition: 0.3s;
    }

    .btn-update {
        background: #6a994e;
        color: white;
        padding: 6px 15px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: bold;
    }

    .btn-update:hover {
        background: #4d7c34;
    }

    .btn-delete {
        background: #d62828;
        color: white;
        padding: 6px 15px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: bold;
    }

    .btn-delete:hover {
        background: #a30000;
    }
</style>
</head>

<body>


<div class="nav">
<a href="admin.jsp" >Home</a>
<a href="viewDetails" >ViewOrders</a>
<a href="adminlogin.jsp">Logout</a>
</div>

<div class="header">🍯 Admin Panel</div>

<div class="table-container">
   <table>
<tr>
    <th>Order ID</th>
    <th>Customer Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Item Name</th>
    <th>Quantity</th>
    <th>Price</th>
    <th>Total Amount</th>
    <th>Order Date</th>
    <th>Completed</th>
    
</tr>

<c:forEach var="od" items="${list}">
    <tr>
 
        <td>${od.orderId}</td>
        <td>${od.customerName}</td>
        <td>${od.customerEmail}</td>
        <td>${od.customerPhone}</td>
        <td>${od.itemName}</td>
        <td>${od.quantity}</td>
        <td>${od.price}</td>
        <td>${od.totalAmount}</td>
        <td>${od.orderDate}</td>
        <td>
    <a href="completedOrder?orderId=${od.orderId}" class="btn-update" style="background:#6a994e; color:#fff; padding:6px 15px; border-radius:8px; text-decoration:none; font-weight:bold;">
        Completed
    </a>
</td>
        
    </tr>
</c:forEach>


</table>
</div>

</body>
</html>