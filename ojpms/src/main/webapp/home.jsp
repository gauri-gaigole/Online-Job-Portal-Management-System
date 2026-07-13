<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>OJPMS - Online Job Portal Management System</title>

<link rel="stylesheet" href="css/home.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

<div class="particles"></div>

<div class="sidebar">

    <div class="logo">
        RMP
    </div>

    <h2>RMP</h2>

    <div class="menu">

        <a href="home.jsp">
            <i class="fa-solid fa-house"></i>
            Home
        </a>

        <a href="#" onclick="loginRequired()">
            <i class="fa-solid fa-briefcase"></i>
            View Jobs
        </a>

        <a href="#" onclick="loginRequired()">
            <i class="fa-solid fa-plus"></i>
            Post Job
        </a>

        <a href="#" onclick="loginRequired()">
            <i class="fa-solid fa-user-tie"></i>
            Recruiter Dashboard
        </a>

        <a href="#" onclick="loginRequired()">
            <i class="fa-solid fa-user"></i>
            User Dashboard
        </a>

        <a href="login.jsp" class="login-link">
            <i class="fa-solid fa-right-to-bracket"></i>
            Login
        </a>

        <a href="register.jsp" class="register-link">
            <i class="fa-solid fa-user-plus"></i>
            Register
        </a>

    </div>

</div>

<div class="main">

    <div class="hero">

        <h1>
            FIND YOUR
            <span>DREAM JOB</span>
        </h1>

        <h2 id="typing">Java Developer</h2>

        <p>
            India's modern platform for Job Seekers and Recruiters.
            Search Jobs, Apply Instantly and Build Your Career.
        </p>

        <div class="hero-btns">

            <a href="login.jsp" class="login-btn">
                LOGIN
            </a>

            <a href="register.jsp" class="register-btn">
                REGISTER
            </a>

        </div>

    </div>

    <div class="floating-area">
	
        <div class="job-card card1">

            <h3>Java Developer</h3>

            <p>12 LPA</p>

            <span>Pune</span>

        </div>

        <div class="job-card card2">

            <h3>React Developer</h3>

            <p>10 LPA</p>

            <span>Mumbai</span>

        </div>

        <div class="job-card card3">

            <h3>Full Stack Developer</h3>

            <p>18 LPA</p>

            <span>Bangalore</span>

        </div>

    </div>

    <div class="stats">

        <div class="stat">

            <h2>500+</h2>

            <p>Jobs</p>

        </div>

        <div class="stat">

            <h2>200+</h2>

            <p>Recruiters</p>

        </div>

        <div class="stat">

            <h2>10K+</h2>

            <p>Candidates</p>

        </div>

    </div>

</div>

<script>

function loginRequired(){

    alert("🔒 Please Login First");

    window.location.href="login.jsp";

}

const texts = [
"Java Developer",
"React Developer",
"Spring Boot Developer",
"Frontend Developer",
"Full Stack Developer"
];

let count = 0;

setInterval(() => {

document.getElementById("typing").innerHTML =
texts[count];

count++;

if(count >= texts.length){
count = 0;
}

},2000);

</script>

</body>
</html>