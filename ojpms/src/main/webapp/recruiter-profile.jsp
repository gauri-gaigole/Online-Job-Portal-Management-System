<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recruiter Profile</title>

<link rel="stylesheet" href="css/profile.css">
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
			<a href="#" class="active">👤 Profile</a>
			<a href="viewjobs">💼 My Jobs</a>
			<a href="home.jsp">🏡 Home</a>
			<a href="logout">🚪 Logout</a>
		</div>

	</div>

	<!-- Main Content -->

	<div class="main">

		<div class="top-buttons">

			<a href="recruiterdashboard.jsp">
				<i class="fa-solid fa-arrow-left"></i> Dashboard
			</a>

		</div>

		<!-- Cover -->

		<div class="cover-banner"></div>

		<!-- Profile Header -->

		<div class="profile-header">

			<div class="profile-image">
				${user.name.substring(0,1)}
			</div>

			<div class="profile-info">

				<h1>${user.name}</h1>

				<h3>${user.role}</h3>

				<p>${user.email}</p>

				<div class="profile-actions">

					<form action="editrecruiterprofile">

						<input type="hidden" name="userId"
							value="${user.id}">

						<button type="submit">
							<i class="fa-solid fa-pen"></i>
							Edit Profile
						</button>

					</form>

				</div>

				<p class="success" style="color:green;">
					${msg}
				</p>

			</div>

		</div>

		<!-- Stats -->

		<div class="stats">

			<div class="stat-card">
				<h2>${user.id}</h2>
				<p>User ID</p>
			</div>

			<div class="stat-card">
				<h2>${user.role}</h2>
				<p>Role</p>
			</div>

			<div class="stat-card">
				<h2>100%</h2>
				<p>Profile Complete</p>
			</div>

			<div class="stat-card">
				<h2>Active</h2>
				<p>Status</p>
			</div>

		</div>

		<!-- Account Information -->

		<div class="section-card">

			<h2>Account Information</h2>

			<p>
				<b>ID :</b> ${user.id}
			</p>

			<br>

			<p>
				<b>Name :</b> ${user.name}
			</p>

			<br>

			<p>
				<b>Email :</b> ${user.email}
			</p>

			<br>

			<p>
				<b>Role :</b> ${user.role}
			</p>

		</div>

		<!-- Skills Section -->

		<div class="section-card">

			<h2>Recruiter Features</h2>

			<div class="skills">

				<span>Job Posting</span>
				<span>Candidate Search</span>
				<span>Recruitment</span>
				<span>Hiring</span>
				<span>Interview Management</span>

			</div>

		</div>

		<!-- Progress -->

		<div class="section-card">

			<h2>Profile Completion</h2>

			<div class="progress">
				<div class="progress-fill">80%</div>
			</div>

		</div>

	</div>

</body>
</html>