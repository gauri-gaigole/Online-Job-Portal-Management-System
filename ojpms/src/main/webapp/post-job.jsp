<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Post Job</title>
<link rel="stylesheet" href="css/post-job.css">
</head>

<body>

<%
	if(session.getAttribute("user")==null)
		response.sendRedirect("login.jsp");
%>

<!-- Sidebar -->

<div class="sidebar">

	<div class="logo-box">
		<div class="logo">OJ</div>
		<h2>RMP</h2>
		<p>Recruiter Portal</p>
	</div>

	<div class="menu">

		<a href="recruiter-dashboard.jsp">🏠 Dashboard</a>

		<a href="post-job.jsp" class="active">💼 Post Job</a>

		<a href="#">📄 My Jobs</a>

		<a href="home.jsp">🏠Home</a>

		<a href="logout">🚪 Logout</a>

	</div>

</div>

<!-- Main Content -->

<div class="main">

	<div class="header-card">

		<div>
			<h1>Create New Job Posting</h1>
			<p>
				Reach thousands of candidates and find the perfect match.
			</p>
		</div>

		<a href="recruiter-dashboard.jsp" class="back-btn">
			← Dashboard
		</a>

	</div>

	<div class="stats">

		<div class="stat-card">
			<h2>500+</h2>
			<p>Active Candidates</p>
		</div>

		<div class="stat-card">
			<h2>120+</h2>
			<p>Jobs Posted</p>
		</div>

		<div class="stat-card">
			<h2>95%</h2>
			<p>Hiring Success</p>
		</div>

	</div>

	<div class="form-section">

		<div class="left-panel">

			<h2>Hire Smarter</h2>

			<p>
				Create attractive job postings and connect with
				top talent from across the country.
			</p>

			<img
			src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
			alt="recruiter">

		</div>

		<div class="form-card">

			<form action="postjob" method="post">

				<div class="input-group">
					<label>Job Title</label>
					<input type="text" name="title" required>
				</div>

				<div class="input-group">
					<label>Location</label>
					<input type="text" name="location" required>
				</div>

				<div class="input-group">
					<label>Salary</label>
					<input type="number" name="salary" required>
				</div>
				
				<div class="input-group">
					<label>Last Date To Apply:</label>
					<input type="date" name="lastDate" required>
				</div>
				
				<div class="input-group">
					<label>Description</label>
					<textarea
					name="description"
					rows="6"
					required></textarea>
				</div>

				<button type="submit">
					POST JOB
				</button>

			</form>

		</div>

	</div>

</div>

</body>
</html>