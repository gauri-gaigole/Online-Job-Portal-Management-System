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

<title>Shortlisted Candidates</title>

<link rel="stylesheet"
href="css/shortlisted-candidates.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

<div class="sidebar">

    <div class="logo-box">

        <div class="logo">OJ</div>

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

        <a href="shortlistedcandidates"
           class="active">
            ⭐ Shortlisted
        </a>

        <a href="logout">
            🚪 Logout
        </a>

    </div>

</div>

<div class="main">

    <div class="topbar">

        <h1>

            <i class="fa-solid fa-star"></i>

            Shortlisted Candidates

        </h1>

    </div>

    <div class="count-card">

        <h2>${shortlisted.size()}</h2>

        <p>Shortlisted Candidates</p>

    </div>

    <div class="candidate-container">

        <c:forEach var="app"
                   items="${shortlisted}">

            <div class="candidate-card">

                <div class="card-header">

                    <div class="avatar">

                        <i class="fa-solid fa-user"></i>

                    </div>

                    <div>

                        <h2>
                            ${app.user.name}
                        </h2>

                        <span class="status">

                            SHORTLISTED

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

                    <a href="recruiterprofile?id=${user.id}"
                       class="profile-btn">

                        View Profile

                    </a>

                  <a href="scheduleinterviewpage?userId=${app.user.id}&jobId=${app.job.id}"
   						class="interview-btn">
   						<i class="fa-solid fa-calendar-days"></i>

  						 Schedule Interview

						</a>

                </div>

            </div>

        </c:forEach>

    </div>

</div>

</body>
</html>