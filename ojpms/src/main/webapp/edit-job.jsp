<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Job | OJPMS</title>

<link rel="stylesheet" href="css/edit-job.css">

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

			<a href="recruiter-dashboard.jsp">
				🏠 Dashboard
			</a>

			<a href="recruiter-profile.jsp">
				👤 Profile
			</a>

			<a href="postedjobs" class="active">
				💼 My Jobs
			</a>

			<a href="home.jsp">
				🏡 Home
			</a>

			<a href="logout">
				🚪 Logout
			</a>

		</div>

	</div>

	<!-- Main Content -->

	<div class="main-content">

		<div class="page-header">

			<div>

				<h1>Edit Job</h1>

				<p>Update your job information.</p>

			</div>

			<a href="postedjobs" class="back-btn">

				<i class="fa-solid fa-arrow-left"></i>

				Back

			</a>

		</div>

		<div class="edit-container">

			<!-- Left Card -->

			<div class="profile-card">

				<div class="profile-circle">

					<i class="fa-solid fa-briefcase"></i>

				</div>

				<h2>${job.title}</h2>

				<h4>JOB DETAILS</h4>

				<p>
					Update your posted job information and keep it accurate
					for applicants.
				</p>

			</div>

			<!-- Form Card -->

			<div class="form-card">

				<form action="editjobs" method="post">

					<input type="hidden"
						name="id"
						value="${job.id}">

					<label>Job Title</label>

					<input type="text"
						name="title"
						value="${job.title}"
						required>

					<label>Location</label>

					<input type="text"
						name="location"
						value="${job.location}"
						required>

					<label>Salary</label>

					<input type="text"
						name="salary"
						value="${job.salary}"
						required>

					<label>Description</label>

					<textarea name="description"
						required>${job.description}</textarea>

					<button type="submit">

						<i class="fa-solid fa-floppy-disk"></i>

						Update Job

					</button>

				</form>

			</div>

		</div>

	</div>

</body>
</html>