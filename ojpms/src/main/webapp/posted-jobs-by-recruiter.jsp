<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Posted Jobs</title>

<link rel="stylesheet" href="css/posted-job-by-recruiter.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>
<body>

    <!-- Sidebar -->

    <div class="sidebar">

        <div class="logo-box">
            <div class="logo">OJ</div>
            <h2>OJPMS</h2>
            <p>Recruiter Portal</p>
        </div>

        <div class="menu">
            <a href="recruiter-dashboard.jsp">🏠 Dashboard</a>
            <a href="recruiter-profile.jsp">👤 Profile</a>
            <a href="postedjobs" class="active">💼 My Jobs</a>
            <a href="home.jsp">🏡 Home</a>
            <a href="logout">🚪 Logout</a>
        </div>

    </div>

    <!-- Main -->

    <div class="main">

        <div class="topbar">

            <h1>
                <i class="fa-solid fa-briefcase"></i>
                My Posted Jobs
            </h1>

            <a href="recruiter-dashboard.jsp" class="back-btn">
                <i class="fa-solid fa-arrow-left"></i>
                Back
            </a>

        </div>

        <div class="count-card">

            <h2>${jobs.size()}</h2>

            <p>Total Jobs Posted</p>

        </div>

        <div class="jobs-container">

            <c:forEach var="job" items="${jobs}">

                <div class="job-card">

                    <div class="job-header">

                        <h2>${job.title}</h2>

                        <span class="job-status">
                            Active
                        </span>

                    </div>

                    <div class="job-body">

                        <p>
                            <strong>Job ID :</strong>
                            ${job.id}
                        </p>

                        <p>
                            <strong>Location :</strong>
                            ${job.location}
                        </p>

                        <p>
                            <strong>Salary :</strong>
                            ${job.salary}
                        </p>

                        <p>
                            <strong>Description :</strong>
                            ${job.description}
                        </p>

                    </div>

                    <div class="job-actions">

                        <a href="fetchjob?id=${job.id}"
                            class="edit-btn">

                            <i class="fa-solid fa-pen"></i>
                            Edit

                        </a>

                        <a href="deletejob?id=${job.id}"
                            class="delete-btn"
                            onclick="return confirm('Are you sure you want to delete this job?')">

                            <i class="fa-solid fa-trash"></i>
                            Delete

                        </a>

                        <a href="viewapplicants?jobId=${job.id}"
                            class="applicants-btn">

                            <i class="fa-solid fa-users"></i>
                            View Applicants

                        </a>

                    </div>

                </div>

            </c:forEach>

        </div>

    </div>

</body>
</html>