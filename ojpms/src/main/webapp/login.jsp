<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>OJPMS Login</title>
<link rel="stylesheet" href="css/login.css">
</head>
<body>

<nav class="navbar">

    <div class="logo-section">
        <div class="logo">💼</div>

        <div class="logo-text">
            <h2>RMP</h2>
            <span>Recruitment Managment Platform</span>
        </div>
    </div>

    <a href="register.jsp" class="register-btn">
        Go To Register
    </a>
     <a href="home.jsp" class="register-btn">
        Home
    </a>

</nav>

<div class="main-container">

    <div class="left-section">

        <h1>
            Your Career <br>
            <span>Opportunities</span><br>
            Start Here
        </h1>

        <p>
            Discover thousands of job opportunities
            and take the next step towards your dream career.
        </p>

        <div class="hiring-box">
            WE ARE HIRING
        </div>

    </div>

    <div class="login-card">

        <h1>Welcome Back!</h1>

        <p class="subtitle">
            Login to your account
        </p>

        <form action="login" method="post">

            <input type="email"
                   name="email"
                   placeholder="Enter Email Address"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Enter Password"
                   required>

            <input type="submit"
                   value="Login"
                   class="login-btn">

        </form>

        <a href="reset.jsp" class="forgot">
            Forgot Password?
        </a>

        <p class="error">${error}</p>

        <p class="success">${msg1}</p>

    </div>

</div>

</body>
</html>