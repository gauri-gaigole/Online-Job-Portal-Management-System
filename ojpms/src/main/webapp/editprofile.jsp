<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile - OJPMS</title>
<link rel="stylesheet" href="css/editprofile.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

	<div class="container">

		<!-- Sidebar -->
		<div class="sidebar">
			<div class="logo-section">
				<div class="logo-circle">OJ</div>
				<h2>OJPMS</h2>
				<p>Job Portal</p>
			</div>

			<ul class="nav-links">
				<li><a href="user-dashboard.jsp"><i
						class="fa-solid fa-house"></i> Dashboard</a></li>

				<li class="active"><a href="#"><i
						class="fa-solid fa-user"></i> Profile</a></li>

				<li><a href="viewjobs"><i
						class="fa-solid fa-briefcase"></i> Jobs</a></li>

				<li><a href="home.jsp"><i
						class="fa-solid fa-home"></i> Home</a></li>

				<li><a href="logout"><i
						class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
			</ul>
		</div>

		<!-- Main Content -->
		<div class="main-content">

			<!-- Header -->
			<div class="header-card">
				<div>
					<h1>Edit Profile</h1>
					<p>Update your profile information and keep your account up to date.</p>
				</div>

				<a href="dashboard.jsp" class="dashboard-btn">
					<i class="fa-solid fa-arrow-left"></i> Dashboard
				</a>
			</div>

			<!-- Stats -->
			<div class="stats-container">

				<div class="stat-card">
					<h2>100%</h2>
					<p>Profile Status</p>
				</div>

				<div class="stat-card">
					<h2>${user.role}</h2>
					<p>Current Role</p>
				</div>

				<div class="stat-card">
					<h2>Active</h2>
					<p>Account Status</p>
				</div>

			</div>

			<!-- Content -->
			<div class="content-section">

				<!-- Profile Card -->
				<div class="profile-card">

					<div class="profile-icon">
						<i class="fa-solid fa-user"></i>
					</div>

					<h2>${user.name}</h2>

					<p>${user.role}</p>

					<span>
						Keep your profile updated to improve your visibility.
					</span>

				</div>

				<!-- Form Card -->
				<div class="form-card">

					<form action="edituserprofile" method="post">

						<label>User ID</label>
						<input type="number" name="id"
							value="${user.id}" readonly>

						<label>Name</label>
						<input type="text" name="name"
							value="${user.name}">

						<label>Email</label>
						<input type="email" name="email"
							value="${user.email}">

						<label>Password</label>
						<input type="password" name="password"
							value="${user.password}">

						<label>Role</label>
						<input type="text" name="role"
							value="${user.role}">

						<button type="submit" class="update-btn">
							Update Profile
						</button>

					</form>

				</div>

			</div>

		</div>

	</div>

</body>
</html>