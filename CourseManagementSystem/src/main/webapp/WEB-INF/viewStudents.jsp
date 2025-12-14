<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.entity.MainData"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard – Registered Students</title>

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">

<style>

/* GLOBAL */
body {
	margin: 0;
	font-family: "Poppins", sans-serif;
	background: #f3f6fc;
	transition: 0.3s;
	overflow-x: hidden;
}

body.dark {
	background: #0d1117;
	color: white;
}

/* NAVBAR */
.navbar {
	width: 100%;
	height: 65px;
	background: #0d6efd;
	color: white;
	display: flex;
	align-items: center;
	padding: 0 25px;
	font-size: 20px;
	font-weight: 600;
	position: fixed;
	top: 0;
	left: 0;
	z-index: 30;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

body.dark .navbar {
	background: #1f6feb;
}

/* DARK MODE BUTTON */
.theme-toggle {
	margin-left: 950px;
	background: white;
	padding: 6px 10px;
	border-radius: 8px;
	cursor: pointer;
	color: #0d6efd;
	font-weight: 600;
	border: 1px solid #e5e7eb;
	transition: 0.3s;
}

body.dark .theme-toggle {
	background: #161b22;
	color: white;
	border: 1px solid #30363d;
}

/* LAYOUT */
.wrapper {
	display: flex;
	width: 100%;
	margin-top: 65px;
}

/* SIDEBAR */
.sidebar {
	width: 260px;
	background: #1f2937;
	height: calc(100vh - 65px);
	color: white;
	padding-top: 20px;
	position: fixed;
	left: 0;
	overflow-y: auto;
	transition: 0.3s;
}

body.dark .sidebar {
	background: #161b22;
}

.sidebar a {
	padding: 14px 22px;
	display: flex;
	align-items: center;
	gap: 10px;
	color: #d1d5db;
	text-decoration: none;
	border-radius: 8px;
	margin: 6px;
	font-weight: 500;
	font-size: 15px;
	transition: 0.25s;
}

.sidebar a:hover {
	background: #374151;
	color: white;
}

body.dark .sidebar a:hover {
	background: #21262d;
}

.sidebar .active {
	background: #0d6efd;
	color: white;
}

body.dark .sidebar .active {
	background: #1f6feb;
}

/* MAIN CONTENT */
.content {
	margin-left: 260px;
	padding: 30px;
	width: calc(100% - 260px);
}

/* PAGE TITLE */
.title {
	font-size: 26px;
	font-weight: 700;
	color: #0d6efd;
	margin-bottom: 25px;
}

body.dark .title {
	color: #58a6ff;
}

/* TABLE BOX */
.table-box {
	background: white;
	padding: 25px;
	border-radius: 14px;
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.07);
	transition: 0.3s;
	overflow-x: auto;
}

body.dark .table-box {
	background: #161b22;
	border: 1px solid #30363d;
	box-shadow: 0 8px 25px rgba(255, 255, 255, 0.06);
}

/* TABLE */
table {
	width: 100%;
	border-collapse: collapse;
}

th {
	background: #0d6efd;
	color: white;
	padding: 14px;
	text-align: left;
	font-size: 15px;
}

body.dark th {
	background: #1f6feb;
}

td {
	padding: 12px;
	border-bottom: 1px solid #ddd;
	font-size: 14px;
}

body.dark td {
	border-bottom: 1px solid #30363d;
}

tbody tr:hover {
	background: rgba(13, 110, 253, 0.07);
}

body.dark tbody tr:hover {
	background: rgba(88, 166, 255, 0.15);
}

/* ----------------------- */
/* ✔ CLEAN PROFESSIONAL BUTTONS */
/* ----------------------- */
.action-btn {
	padding: 8px 14px;
	border-radius: 6px;
	font-size: 13px;
	font-weight: 500;
	cursor: pointer;
	background: #e5e7eb;
	color: #111;
	border: 1px solid #d1d5db;
	transition: 0.2s ease-in-out;
	min-width: 120px; /* same width */
	text-align: center;
}

/* Hover */
.action-btn:hover {
	background: #d1d5db;
}

/* Add Certificate */
.btn-add {
	border-color: #22c55e;
	color: #15803d;
}

.btn-add:hover {
	background: #dcfce7;
}

/* Update */
.btn-update {
	border-color: #3b82f6;
	color: #2563eb;
}

.btn-update:hover {
	background: #dbeafe;
}

/* Delete */
.btn-delete {
	border-color: #ef4444;
	color: #b91c1c;
}

.btn-delete:hover {
	background: #fee2e2;
}

/* DARK MODE */
body.dark .action-btn {
	background: #21262d;
	color: #e6edf3;
	border: 1px solid #30363d;
}

body.dark .action-btn:hover {
	background: #30363d;
}

body.dark .btn-add:hover {
	background: rgba(35, 209, 96, 0.2);
}

body.dark .btn-update:hover {
	background: rgba(56, 139, 253, 0.2);
}

body.dark .btn-delete:hover {
	background: rgba(248, 81, 73, 0.2);
}

/* LOGOUT POPUP */
.logout-popup {
	display: none;
	position: fixed;
	inset: 0;
	background: rgba(0, 0, 0, 0.65);
	justify-content: center;
	align-items: center;
	z-index: 999;
}

.logout-box {
	background: white;
	padding: 25px;
	border-radius: 12px;
	width: 300px;
	text-align: center;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.25);
}

body.dark .logout-box {
	background: #161b22;
	color: white;
	border: 1px solid #30363d;
}

.btn-cancel {
	background: #6c757d;
	color: white;
}

.btn-logout {
	background: #dc3545;
	color: white;
}
</style>

</head>

<body>

	<!-- NAVBAR -->
	<div class="navbar">
		Admin Dashboard – Registered Students
		<div class="theme-toggle" onclick="toggleTheme()">🌙</div>
	</div>

	<div class="wrapper">

		<!-- SIDEBAR -->
		<div class="sidebar">
			<a href="addCourse"><i class="bi bi-plus-circle"></i> Add Course</a>
			<a href="viewCourses"><i class="bi bi-journal-text"></i> View
				Courses</a> <a href="signup"><i class="bi bi-person-plus"></i>
				Register Student</a> <a href="viewStudents" class="active"><i
				class="bi bi-people"></i> View All Students</a> <a
				href="javascript:void(0)" onclick="openLogoutPopup()"><i
				class="bi bi-box-arrow-right"></i> Logout</a>
		</div>

		<!-- MAIN CONTENT -->
		<div class="content">
			<h2 class="title">Registered Students</h2>

			<div class="table-box">

				<%
				List<MainData> allStudents = (List<MainData>) request.getAttribute("allStudents");

				if (allStudents == null || allStudents.isEmpty()) {
				%>

				<p style="text-align: center; font-size: 16px;">No students
					found.</p>

				<%
				} else {
				%>

				<table>
					<thead>
						<tr>
							<th>ID</th>
							<th>Student ID</th>
							<th>Name</th>
							<th>Email</th>
							<th>Course</th>
							<th>Certificate</th>
							<th>Update</th>
							<th>Delete</th>
						</tr>
					</thead>

					<tbody>
						<%
						for (MainData student : allStudents) {
						%>
						<tr>
							<td><%=student.getId()%></td>
							<td><%=student.getStudentId()%></td>
							<td><%=student.getStudentUsername()%></td>
							<td><%=student.getStudentEmail()%></td>
							<td><%=student.getCourseName()%></td>

							<td>
								<form action="uploadCertificate" method="post" enctype="multipart/form-data">
    <input type="hidden" name="studentId" value="<%=student.getId()%>">

    <input type="file" name="file" id="file_<%=student.getId()%>" 
           style="display:none" onchange="this.form.submit()">

    <button type="button" class="action-btn btn-add"
            onclick="document.getElementById('file_<%=student.getId()%>').click()">
        Upload
    </button>
</form>



							</td>




							<td><button class="action-btn btn-update">Update</button></td>
							<td><button class="action-btn btn-delete">Delete</button></td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>

				<%
				}
				%>

			</div>

		</div>

	</div>

	<!-- LOGOUT POPUP -->
	<div class="logout-popup" id="logoutPopup">
		<div class="logout-box">
			<h4>Confirm Logout</h4>
			<p>Are you sure you want to logout?</p>

			<button class="btn-cancel" onclick="closeLogoutPopup()">Cancel</button>
			<a href="login" class="btn-logout">Logout</a>
		</div>
	</div>

	<script>
		function toggleTheme() {
			document.body.classList.toggle("dark");
			document.querySelector(".theme-toggle").innerHTML = document.body.classList
					.contains("dark") ? "☀️" : "🌙";
		}

		function openLogoutPopup() {
			document.getElementById("logoutPopup").style.display = "flex";
		}

		function closeLogoutPopup() {
			document.getElementById("logoutPopup").style.display = "none";
		}
	</script>

</body>
</html>
