<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Waffle Store Login</title>

<style>




    body {
        margin: 0;
        padding: 0;
        background: #f7e8c9; /* light waffle cream */
        font-family: 'Poppins', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 120vh;
         background-image:url("login.png");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;

           padding-top:10px;
            transition: background-image 0.5s ease;
    }

    .login-container {
        background: #fff7e1; /* light buttery yellow */
        padding: 40px 35px;
        width: 360px;
        border-radius: 15px;
        box-shadow: 0px 4px 20px rgba(0,0,0,0.15);
        border: 2px solid #e5c27b;
    }

    .login-container h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #a56336; /* waffle brown */
        font-size: 28px;
        font-weight: 700;
    }

    .login-container label {
        font-size: 15px;
        color: #5a3e24;
        font-weight: 600;
    }

    .login-container input {
        width: 100%;
        padding: 12px;
        margin-top: 6px;
        margin-bottom: 18px;
        border: 2px solid #deb86d; /* golden waffle */
        border-radius: 8px;
        font-size: 15px;
        background: #fff;
        transition: 0.3s;
    }

    .login-container input:focus {
        border-color: #b67a2d; /* dark caramel */
        outline: none;
        box-shadow: 0px 0px 6px #f0c880;
    }

    .login-container button {
        width: 100%;
        padding: 12px;
        background: #c87f3d; /* caramel brown */
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
        font-weight: bold;
    }

    .login-container button:hover {
        background: #a56326; /* darker caramel */
    }

</style>

</head>
<body>

<div class="login-container">
    <h2>Waffle Store Login</h2>

    <form action="adminlogin">
        <label>Enter your Email:</label>
        <input type="email" name="email" required>

        <label>Enter your Password:</label>
        <input type="password" name="password" required>

        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>
