<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page isELIgnored="false"%>

<%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Applications</title>

<link rel="stylesheet"
href="css/my-applications.css">

</head>

<body>

<%
	if(session.getAttribute("user")==null)
		response.sendRedirect("login.jsp");
%>

<!-- Sidebar -->

<div class="sidebar">

	<div class="logo-box">

		<div class="logo">RMP</div>

		<h2>RMP</h2>

		<p>Job Seeker Portal</p>

	</div>

	<div class="menu">

		<a href="user-dashboard.jsp">
			🏠 Dashboard
		</a>

		<a href="viewjob">
			💼 Browse Jobs
		</a>

		<a href="myapplications" class="active">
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

<!-- Main -->

<div class="main">

	<div class="topbar">

		<a href="user-dashboard.jsp"
		class="back-btn">
			← Dashboard
		</a>

		<a href="logout"
		class="logout-btn">
			Logout
		</a>

	</div>

	<h1>My Applications</h1>

	<!-- Cards -->

	<div class="cards">

		<div class="card">
			<h2>${totalApplications}</h2>
			<p>Total Applications</p>
		</div>

		<div class="card">
			<h2>${totalApplications}</h2>
			<p>Applied Jobs</p>
		</div>

	</div>

	<!-- Table -->

	<div class="table-section">

		<h2>Applied Jobs</h2>

		<table>

			<tr>
				<th>Job ID</th>
				<th>Job Title</th>
				<th>Location</th>
				<th>Salary</th>
				<th>Description</th>
			</tr>

			<c:forEach items="${applications}" var="app">
			    <tr>
			        <td>${app.job.id}</td>
			        <td>${app.job.title}</td>
			        <td>${app.job.location}</td>
			        <td>${app.job.salary}</td>
			        <td>${app.job.description}</td>
			    </tr>
			</c:forEach>

		</table>

	</div>

</div>

</body>
</html>