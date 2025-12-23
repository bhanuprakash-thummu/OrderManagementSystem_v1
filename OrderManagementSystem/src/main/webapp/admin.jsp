<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
body{
background-image:url("admin.png");
  background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
           min-height:500px;
           padding-top:10px;
            transition: background-image 0.5s ease;

}

  .nav {
        display: flex;
        justify-content: center;
        gap: 40px;
        font-size: 20px;
        margin-top: 20px;
    }

    .nav a {
        text-decoration: none;
        color: black;
        font-weight: bold;
        
        }
</style>
<body>

<div class="nav">
<a href="admin.jsp" >Home</a>
<a href="viewDetails" >ViewOrders</a>
<a href="adminlogin.jsp">Logout</a>
</div>

</body>
</html>