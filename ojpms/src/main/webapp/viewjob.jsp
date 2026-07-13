<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<title>Browse Jobs</title>
<link rel="stylesheet" href="css/viewjob.css">
</head>

<body>

<div class="sidebar">

    <div class="logo-box">

        <div class="logo">RMP</div>

        <h2>RMP</h2>

        <p>Job Seeker Portal</p>

    </div>

    <div class="menu">

        <a href="user-dashboard.jsp">
            Dashboard
        </a>

        <a href="viewjob" class="active">
            Browse Jobs
        </a>

		<a href="home.jsp" class="back-btn">
			Home
		</a>
		
        <a href="logout">
            Logout
        </a>

    </div>

</div>

<div class="main">

    <div class="topbar">

        <a href="user-dashboard.jsp" class="back-btn">
            ← Back
        </a>

        <a href="logout" class="logout-btn">
            Logout
        </a>

    </div>

    <div class="page-title">

        <h1>Browse Jobs</h1>

        <p>
            Find the perfect opportunity for your career.
        </p>

    </div>

    <form action="" class="search-box">

        <input
        type="text"
        name="search"
        placeholder="Search Jobs Here...">

        <input
        type="submit"
        value="Search">

        <a href="viewjob" class="refresh-btn">
            Refresh
        </a>

    </form>

    <c:if test="${empty jobs}">
        <h2 class="not-found">
            No Job Found
        </h2>
    </c:if>

    <c:forEach var="job" items="${jobs}">

        <div class="job-card">

            <div class="job-info">

                <h2>${job.title}</h2>

                <p>
                    <strong>Description:</strong>
                    ${job.description}
                </p>

                <p>
                    <strong>Location:</strong>
                    ${job.location}
                </p>

                <p>
                    <strong>Salary:</strong>
                    ₹${job.salary}
                </p>
                
                <p>
					<strong>Last Date To Apply:</strong>
					${job.lastDate}
				</p>

            </div>

            <%-- <div class="job-action">

                <form action="applyjob" method="post">

                    <input
                    type="hidden"
                    name="jobId"
                    value="${job.id}">

                    <input
                    type="submit"
                    value="Apply Now"
                    class="apply-btn">

                </form>

                <c:if test="${errorJobId == job.id}">
                    <p class="error-msg">
                        ${error}
                    </p>
                </c:if>

            </div> --%>
            
            <div class="job-action">

    <c:set var="today"
           value="<%= java.time.LocalDate.now() %>" />

    <c:choose>

        <c:when test="${today.toString().compareTo(job.lastDate) <= 0}">

            <form action="applyjob" method="post">

                <input
                type="hidden"
                name="jobId"
                value="${job.id}">

                <input
                type="submit"
                value="Apply Now"
                class="apply-btn">

            </form>

        </c:when>

        <c:otherwise>

            <div class="closed-job">
                ❌ Application Closed
            </div>

        </c:otherwise>

    </c:choose>

    <c:if test="${errorJobId == job.id}">
        <p class="error-msg">
            ${error}
        </p>
    </c:if>

</div>

        </div>

    </c:forEach>

</div>

</body>
</html>