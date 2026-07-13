<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>OJPMS Register</title>
<link rel="stylesheet" href="css/register.css">
</head>

<body>

    <!-- NAVBAR -->

    <nav class="navbar">

        <div class="logo-section">

            <div class="logo">
                💼
            </div>

            <div>
               <h2>RMP</h2>
            <span>Recruitment Managment Platform</span>
            </div>

        </div>

        <a href="login.jsp" class="register-btn">
            Go To Login
        </a>
        
        <a href="home.jsp" class="register-btn">
        Home
    </a>

    </nav>

    <!-- MAIN SECTION -->

    <div class="main-container">

        <!-- LEFT SIDE -->

        <div class="left-section">

            <h1>
                Start Your <br>
                <span>Career Journey</span><br>
                Today
            </h1>

            <p>
                Join thousands of job seekers and recruiters.
                Create your account and start exploring exciting opportunities.
            </p>

            <div class="hiring-box">
                CREATE ACCOUNT
            </div>

        </div>

        <!-- REGISTER CARD -->

        <div class="login-card">

            <h1>Create Account</h1>

            <p class="subtitle">
                Register to continue
            </p>

            <form action="register" method="post">

                <input
                    type="text"
                    name="name"
                    placeholder="Enter Full Name"
                    required>

                <input
                    type="email"
                    name="email"
                    placeholder="Enter Email Address"
                    required>

                <input
                    type="password"
                    name="password"
                    placeholder="Create Password"
                    required>

                <select name="role" required>

                    <option value="">
                        Select Role
                    </option>

                    <option value="JOB_SEEKER">
                        Job Seeker
                    </option>

                    <option value="RECRUITER">
                        Recruiter
                    </option>

                </select>

                <input
                    type="submit"
                    value="Register"
                    class="login-btn">

            </form>

        </div>

    </div>

</body>
</html>