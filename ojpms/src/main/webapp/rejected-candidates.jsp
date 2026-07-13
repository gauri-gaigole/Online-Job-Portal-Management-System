<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page isELIgnored="false"%>

<%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Rejected Candidates</title>

<link rel="stylesheet"
href="css/rejected-candidates.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

<div class="sidebar">

    <div class="logo-box">

        <div class="logo">
            OJ
        </div>

        <h2>OJPMS</h2>

        <p>Recruiter Portal</p>

    </div>

    <div class="menu">

        <a href="recruiter-dashboard.jsp">
            🏠 Dashboard
        </a>

        <a href="postedjobs">
            💼 My Jobs
        </a>

        <a href="shortlistedcandidates">
            ⭐ Shortlisted
        </a>

        <a href="rejectedcandidates"
           class="active">
            ❌ Rejected
        </a>

        <a href="logout">
            🚪 Logout
        </a>

    </div>

</div>

<div class="main">

    <div class="topbar">

        <h1>

            <i class="fa-solid fa-circle-xmark"></i>

            Rejected Candidates

        </h1>

    </div>

    <div class="count-card">

        <h2>${rejected.size()}</h2>

        <p>Rejected Candidates</p>

    </div>

    <div class="candidate-container">

        <c:forEach var="app"
                   items="${rejected}">

            <div class="candidate-card">

                <div class="card-header">

                    <div class="avatar">

                        <i class="fa-solid fa-user"></i>

                    </div>

                    <div>

                        <h2>
                            ${app.user.name}
                        </h2>

                        <span class="rejected-status">

                            REJECTED

                        </span>

                    </div>

                </div>

                <div class="card-body">

                    <p>

                        <i class="fa-solid fa-envelope"></i>

                        ${app.user.email}

                    </p>

                    <p>

                        <i class="fa-solid fa-briefcase"></i>

                        ${app.job.title}

                    </p>

                    <p>

                        <i class="fa-solid fa-location-dot"></i>

                        ${app.job.location}

                    </p>

                </div>

                <div class="card-actions">

                    <a href="recruiterprofile?id=${app.user.id}"
                       class="profile-btn">

                        View Profile

                    </a>

                    <a href="shortlistcandidate?userId=${user.id}&jobId=${jobId}"
                       class="restore-btn">

                        Move To Shortlist

                    </a>

                </div>

            </div>

        </c:forEach>

    </div>

</div>

</body>
</html>