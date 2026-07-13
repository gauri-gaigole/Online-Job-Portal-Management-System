<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Schedule Interview</title>

<link rel="stylesheet"
href="css/schedule-interview.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

<!-- Sidebar -->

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

        <a href="shortlistedcandidates"
           class="active">
            ⭐ Shortlisted
        </a>

        <a href="rejectedcandidates">
            ❌ Rejected
        </a>

        <a href="logout">
            🚪 Logout
        </a>

    </div>

</div>

<!-- Main -->

<div class="main">

    <div class="topbar">

        <h1>

            <i class="fa-solid fa-calendar-days"></i>

            Schedule Interview

        </h1>

        <a href="shortlistedcandidates"
           class="back-btn">

            <i class="fa-solid fa-arrow-left"></i>

            Back

        </a>

    </div>

    <!-- Info Card -->

    <div class="info-card">

        <div class="id-box">

            Candidate ID :
            <strong>${userId}</strong>

        </div>

        <div class="id-box">

            Job ID :
            <strong>${jobId}</strong>

        </div>

    </div>

    <!-- Form Card -->

    <div class="form-card">

        <form action="scheduleinterview"
              method="post">

            <input type="hidden"
                   name="userId"
                   value="${userId}">

            <input type="hidden"
                   name="jobId"
                   value="${jobId}">

            <div class="input-group">

                <label>

                    Interview Date

                </label>

                <input type="date"
                       name="date"
                       required>

            </div>

            <div class="input-group">

                <label>

                    Interview Time

                </label>

                <input type="time"
                       name="time"
                       required>

            </div>

            <div class="input-group">

                <label>

                    Interview Mode

                </label>

                <select name="mode">

                    <option value="Online">
                        Online
                    </option>

                    <option value="Offline">
                        Offline
                    </option>

                </select>

            </div>

            <button type="submit"
                    class="schedule-btn">

                <i class="fa-solid fa-paper-plane"></i>

                Schedule & Send Mail

            </button>

        </form>

    </div>

</div>

</body>
</html>