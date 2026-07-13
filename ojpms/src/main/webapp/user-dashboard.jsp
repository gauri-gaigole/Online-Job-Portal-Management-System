<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>
<link rel="stylesheet" href="css/user-dashboard.css">
</head>

<body>

<%
	if(session.getAttribute("user")==null)
		response.sendRedirect("login.jsp");
%>

<!-- Sidebar -->

<div class="sidebar">

	<div class="logo-box">

		<div class="logo">
			RMP
		</div>

		<h2>RMP</h2>

		<p>Job Seeker Portal</p>

	</div>

	<div class="menu">

		<a href="user-dashboard.jsp" class="active">
			🏠 Dashboard
		</a>

		<a href="viewjob">
			💼 Browse Jobs
		</a>

		<a href="myapplications">
			📄 My Applications
		</a>

		<a href="#">
			❤️ Saved Jobs
		</a>

		<a href="profile.jsp">
			👤 Profile
		</a>

		<a href="logout">
			🚪 Logout
		</a>

	</div>

</div>

<!-- Main Content -->

<div class="main">

	<div class="topbar">

		<a href="login.jsp" class="back-btn">
			← Back
		</a>

		<a href="home.jsp" class="back-btn">
			Home
		</a>
		
		<a href="logout" class="logout-btn">
			Logout
		</a>

	</div>

	<div class="welcome-card">

		<div>

			<h1>
				Welcome Back,
				<span>${user.name}</span> 👋
			</h1>

			<p>
				Explore new opportunities and take the next step in your career.
			</p>

		</div>

	</div>

	<div class="cards">

		<div class="card" onclick="window.location.href='viewjob'" >
			<h2>12</h2>
			<p>Applications</p>
		</div>

		<div class="card">
			<h2>5</h2>
			<p>Saved Jobs</p>
		</div>

		<div class="card">
			<h2>2</h2>
			<p>Interview Calls</p>
		</div>

		<div class="card">
			<h2>3</h2>
			<p>Offers</p>
		</div>

	</div>

	<div class="job-section">

		<h2>Find Your Dream Job</h2>

		<p>
			Browse thousands of jobs from top recruiters and apply instantly.
		</p>

		<a href="viewjob" class="browse-btn">
			Browse Jobs
		</a>

	</div>

</div>

</body>
</html>