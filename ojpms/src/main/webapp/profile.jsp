<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>
<link rel="stylesheet" href="css/profile.css">
</head>
<body>

<%
	if(session.getAttribute("user")==null)
		response.sendRedirect("login.jsp");
%>

<div class="sidebar">

	<div class="logo-box">
		<div class="logo">💼</div>
		<h2>RMP</h2>
		<p>Job Seeker Portal</p>
	</div>

	<div class="menu">
		<a href="user-dashboard.jsp">Dashboard</a>
		<a href="viewjob">Browse Jobs</a>
		<a href="#">Applications</a>
		<a href="profile.jsp" class="active">Profile</a>
		<a href="logout">Logout</a>
	</div>

</div>

<div class="main">

	<div class="top-buttons">
		<a href="index.jsp">Home</a>
		<a href="user-dashboard.jsp">Back</a>
		<a href="logout">Logout</a>
	</div>

	<!-- Cover Banner -->

	<div class="cover-banner">
		
	</div>

	<!-- Profile Header -->

	<div class="profile-header">

		<div class="profile-image">
			${user.name.substring(0,1)}
		</div>

		<div class="profile-info">

			<h1>${user.name}</h1>

			<h3>${user.role}</h3>

			<p>Pune, Maharashtra, India</p>

			<p>${user.email}</p>

			<div class="profile-actions">

				<form action="editprofile">
				<input type="text" hidden="" name="userId" value="${user.id }">
				<!-- <input type="submit" value="Edit"> -->
				 <button type="submit">Edit Profile</button>
				</form>
				
				  
				
				<!-- <button>Upload Resume</button> -->
				
				<p class="success" style="color: green;">${msg}</p>
			</div>

		</div>

	</div>

	<!-- Stats -->

	<div class="stats">

		<div class="stat-card">
			<h2>12</h2>
			<p>Applications</p>
		</div>

		<div class="stat-card">
			<h2>5</h2>
			<p>Saved Jobs</p>
		</div>

		<div class="stat-card">
			<h2>2</h2>
			<p>Interviews</p>
		</div>

		<div class="stat-card">
			<h2>3</h2>
			<p>Offers</p>
		</div>

	</div>

	<!-- About -->

	<div class="section-card">

		<h2>About</h2>

		<p>
			Passionate Full Stack Developer with strong skills in Java,
			Spring Boot, Hibernate, SQL, HTML, CSS, JavaScript and React.
		</p>

	</div>

	<!-- Skills -->

	<div class="section-card">

		<h2>Skills</h2>

		<div class="skills">

			<span>Java</span>
			<span>Spring Boot</span>
			<span>Hibernate</span>
			<span>SQL</span>
			<span>React</span>
			<span>HTML</span>
			<span>CSS</span>
			<span>JavaScript</span>

		</div>

	</div>

	<!-- Completion -->

	<div class="section-card">

		<h2>Profile Completion</h2>

		<div class="progress">

			<div class="progress-fill">
				80%
			</div>

		</div>

	</div>

</div>

</body>
</html>