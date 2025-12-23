<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix = "c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Employee Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-image:url("register.png");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 125vh;
            padding-top:250px;
            
       
            transition: background-image 0.5s ease;
        }


        .container {
        background: #D4FCFC; /* cyan */
        padding: 40px 35px;
        width: 450px;
        border-radius: 15px;
        box-shadow: 0px 4px 20px rgba(0,0,0,0.15);
        border: 2px solid #e5c27b;
        margin-left: 35%;
        
		
        }
      


        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-top: 12px;
            font-weight: bold;
        }

        input,
        select,
        textarea {
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #aaa;
            border-radius: 5px;
        }

      

        button {
        	width: 100%;
            margin-top: 20px;
            padding: 12px;
            background-color: lightblue;
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #005f9e;
        }

        
    </style>
</head>

<body>
    

    <div id="home" class="container">
		<form action="saveemployeee" >
            <h1 style="text-align: center;">Order With Us</h1>
            
            <c:choose>
            <c:when test="${status}!=null">
            <h1 style ="color:green"><c:out value="${status}"></c:out></h1>
            </c:when>
            <c:otherwise>
            	<h1><c:out value="${status}"></c:out></h1>
            </c:otherwise>
            </c:choose>
            
            <label for="name">Enter Your Name</label>
            <input type="text" name="name" required />

            <label for="email">Enter Your Email</label>
            <input type="text" name="email" required />


            <label for="mobile">Enter Your Mobile Number</label>
            <input type="text" name="mobile" pattern="[0-9]{10}" required />


            <button type="submit">Register</button>
        </form>
    </div>
   

 

</body>

</html>