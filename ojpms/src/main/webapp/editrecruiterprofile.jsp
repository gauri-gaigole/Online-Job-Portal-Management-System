<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Recruiter Profile</title>

<link rel="stylesheet" href="css/editrecruiterprofile.css">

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
			<a href="recruiter-dashboard.jsp">🏠 Dashboard</a>
			<a class="active" href="#">👤 Edit Profile</a>
			<a href="viewjobs">💼 My Jobs</a>
			<a href="home.jsp">🏡 Home</a>
			<a href="logout">🚪 Logout</a>
		</div>

	</div>

	<div class="main">

		<div class="header-card">

			<div>
				<h1>Edit Profile</h1>
				<p>Update your recruiter account information.</p>
			</div>

			<a href="recruiterprofile.jsp" class="back-btn">
				<i class="fa-solid fa-arrow-left"></i> Back
			</a>

		</div>

		<div class="content-area">

			<div class="profile-card">

				<div class="profile-image">
					${user.name.substring(0,1)}
				</div>

				<h2>${user.name}</h2>

				<p>${user.role}</p>

				<span>
					Keep your profile information updated.
				</span>

			</div>

			<div class="form-card">

				<form action="editrecruiterprofiles" method="post">

					<label>User ID</label>
					<input type="number"
						name="id"
						value="${user.id}"
						readonly>

					<label>Name</label>
					<input type="text"
						name="name"
						value="${user.name}">

					<label>Email</label>
					<input type="email"
						name="email"
						value="${user.email}">

					<label>Password</label>
					<input type="password"
						name="password"
						value="${user.password}">

					<label>Role</label>
					<input type="text"
						name="role"
						value="${user.role}">

					<button type="submit">
						<i class="fa-solid fa-floppy-disk"></i>
						Update Profile
					</button>

				</form>

			</div>

		</div>

	</div>

</body>
</html>