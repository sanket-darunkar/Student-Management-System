<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard – Student Details</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

/* GLOBAL */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: #f3f6fc;
    overflow-x: hidden;
    transition: 0.3s;
}

/* DARK MODE */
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
    z-index: 20;
    box-shadow: 0 2px 10px rgba(0,0,0,0.2);
}

/* Dark navbar */
body.dark .navbar {
    background: #1f6feb;
}

/* DARK MODE BUTTON */
.theme-toggle {
    margin-left: 1030px;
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

/* LAYOUT WRAPPER */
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
    overflow-y: auto;
    box-shadow: 2px 0 10px rgba(0,0,0,0.1);
    transition: 0.3s;
}

/* dark sidebar */
body.dark .sidebar {
    background: #161b22;
}

/* sidebar links */
.sidebar a {
    padding: 14px 22px;
    display: block;
    color: #d1d5db;
    text-decoration: none;
    border-radius: 8px;
    margin: 6px;
    font-weight: 500;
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

/* DARK active */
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
.page-title {
    font-size: 26px;
    font-weight: 700;
    color: #0d6efd;
}

body.dark .page-title {
    color: #58a6ff;
}

/* DETAILS BOX */
.details-box {
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.07);
    max-width: 520px;
    transition: 0.3s;
}

body.dark .details-box {
    background: #161b22;
    border: 1px solid #30363d;
    box-shadow: 0 8px 25px rgba(255,255,255,0.06);
}

/* LABEL */
.details-box label {
    font-weight: 600;
    color: #0d6efd;
}

body.dark .details-box label {
    color: #58a6ff;
}

/* INPUT FIELD */
.input-field {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: 1px solid #ccc;
    margin-bottom: 15px;
    background: #f9f9f9;
    font-size: 15px;
    transition: 0.25s;
}

.input-field:focus {
    border-color: #0d6efd;
    outline: none;
    box-shadow: 0 0 6px rgba(13,110,253,0.4);
}

body.dark .input-field {
    background: #0d1117;
    border: 1px solid #30363d;
    color: white;
}

/* BUTTON */
.btn {
    padding: 12px 20px;
    color: white;
    background: #0d6efd;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    font-size: 15px;
    font-weight: 600;
    transition: 0.25s;
}

.btn:hover {
    background: #0b5ed7;
}

/* Dark Button */
body.dark .btn {
    background: #1f6feb;
}

body.dark .btn:hover {
    background: #1558b0;
}

</style>

</head>
<body>

<div class="navbar">
    Student Portal – Student Details
    <div class="theme-toggle" onclick="toggleTheme()">🌙</div>
</div>

<div class="wrapper">

    <!-- Sidebar -->
    <div class="sidebar">
        <a href="student-details" class="active">Student Details</a>
        <a href="goToAvailableCourses">Available Courses</a>
        <a href="alreadyEnrolled">Your Enrolled Courses</a>
        <a href="pending-fees">Pending Fees</a>
        <a href="certificate">Certificate Section</a>
        <a href="login">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content">

        <h2 class="page-title">Student Details</h2>

        <div class="details-box">

            <form action="update-student" method="post">

                <input type="hidden" name="password" value="${student.password}">

                <label>ID</label>
                <input class="input-field" type="text" name="id" value="${student.id}" readonly>

                <label>Username</label>
                <input class="input-field" type="text" name="username" value="${student.username}" readonly>

                <label>Email</label>
                <input class="input-field" type="text" name="email" value="${student.email}">

                <label>Phone Number</label>
                <input class="input-field" type="text" name="phoneNumber" value="${student.phoneNumber}">

                <label>Gender</label>
                <input class="input-field" type="text" name="gender" value="${student.gender}" readonly>

                <label>Address</label>
                <input class="input-field" type="text" name="address" value="${student.address}">

                <button class="btn" type="submit">Save Changes</button>

            </form>

        </div>

    </div>

</div>

<script>
function toggleTheme() {
    document.body.classList.toggle("dark");

    const btn = document.querySelector(".theme-toggle");
    btn.innerHTML = document.body.classList.contains("dark") ? "☀️" : "🌙";
}
</script>

</body>
</html>
