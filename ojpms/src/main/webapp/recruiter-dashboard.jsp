<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recruiter Dashboard</title>
<link rel="stylesheet" href="css/recruiter.css">
</head>

<body>

<%
if(session.getAttribute("user")==null)
    response.sendRedirect("login.jsp");
%>

<!-- Sidebar -->

<div class="sidebar">

    <div class="logo-section">

        <div class="logo">
            RMP
        </div>

        <div class="logo-text">
            <h2>RMP</h2>
            <p>Recruiter Portal</p>
        </div>

    </div>

    <div class="menu">

        <a href="recruiter-dashboard.jsp">Dashboard</a>

        <a href="post-job.jsp">Post Job</a>

        <a href="recruiterprofile?id=${user.id}">Profile</a>
      <%--   <p>${user.id}</p> --%>

        <a href="postedjobs">Posted-Jobs</a>

       <a href="shortlistedcandidates">⭐ Shortlisted</a>

        <a href="rejectedcandidates">❌ Rejected</a>

        <a href="#">Settings</a>

    </div>

</div>

<!-- Main Content -->

<div class="main">

    <!-- Topbar -->

    <div class="topbar">

        <input
            type="text"
            placeholder="Search jobs, applications..."
            class="search">

        <div class="nav-links">

            <a href="home.jsp">Home</a>

            <a href="register.jsp">Register</a>

            <a href="login.jsp">Login</a>

            <a href="logout" class="logout">Logout</a>

        </div>

    </div>

    <!-- Welcome Banner -->

    <div class="welcome">

        <div>

            <h1>
                Welcome Back,
                <span>${user.name}</span>
            </h1>

            <p>
                Manage job postings and find the best candidates.
            </p>

            <a href="post-job.jsp" class="post-btn">
                + Post New Job
            </a>

        </div>

    </div>

    <!-- Dashboard Cards -->

    <div class="cards">

        <div class="card">
            <h1>12</h1>
            <p>Active Jobs</p>
        </div>

        <div class="card">
            <h1>128</h1>
            <p>Applications</p>
        </div>

        <div class="card">
            <h1>24</h1>
            <p>Shortlisted</p>
        </div>

    </div>

    <!-- Recent Jobs -->

    <div class="table-section">

        <h2>Recent Job Postings</h2>

        <table>

            <tr>
                <th>Job Title</th>
                <th>Applications</th>
                <th>Status</th>
            </tr>

            <tr>
                <td>Java Developer</td>
                <td>25</td>
                <td class="status">Active</td>
            </tr>

            <tr>
                <td>Frontend Developer</td>
                <td>18</td>
                <td class="status">Active</td>
            </tr>

            <tr>
                <td>UI/UX Designer</td>
                <td>10</td>
                <td class="status">Active</td>
            </tr>

        </table>

    </div>

</div>

</body>
</html>