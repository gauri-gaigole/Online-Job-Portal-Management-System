<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>
<link rel="stylesheet" href="css/reset.css">
</head>

<body>

<!-- Navbar -->

<nav class="navbar">

    <div class="logo-section">

        <div class="logo">
           	RMP
        </div>

        <div>
           <h2>RMP</h2>
            <span>Recruitment Managment Platform</span>
        </div>

    </div>

    <div class="nav-links">

        <a href="login.jsp">
            Login
        </a>

        <a href="register.jsp" class="register-btn">
            Register
        </a>

    </div>

</nav>

<!-- Main Section -->

<div class="main-container">

    <div class="left-section">

        <h1>
            Reset Your
            <span>Password</span>
        </h1>

        <p>
            Secure your account by creating a new password.
            Enter your registered email address and choose a strong password.
        </p>

        <div class="info-box">
            🔐 Account Security First
        </div>

    </div>

    <div class="form-card">

        <h1>Reset Password</h1>

        <p class="subtitle">
            Enter your details below
        </p>

        <form action="reset">

            <input
            type="email"
            name="email"
            placeholder="Enter Registered Email"
            required>

            <input
            type="password"
            name="password"
            placeholder="Enter New Password"
            required>

            <input
            type="submit"
            value="Reset Password"
            class="reset-btn">

        </form>

        <a href="login.jsp" class="back-login">
            Back To Login
        </a>

        <p class="message">
            ${msg2}
        </p>

    </div>

</div>

</body>
</html>