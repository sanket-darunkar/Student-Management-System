<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard - Available Courses</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

/* GLOBAL */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: #f3f6fc;
    display: flex;
    overflow-x: hidden;
    transition: 0.3s;
}

/* DARK MODE BACKGROUND */
body.dark {
    background: #0d1117;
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
    position: fixed;
    top: 0;
    left: 0;
    z-index: 20;
    box-shadow: 0 2px 10px rgba(0,0,0,0.15);
}

/* Dark navbar */
body.dark .navbar {
    background: #1f6feb;
}

/* Make left and right side equal-width columns */
.nav-left {
    flex: 3;
    font-size: 20px;
    font-weight: 600;
}

.nav-right {
    flex: 1;
    text-align: center;
    font-size: 14px;
    line-height: 1.2;
    color: white;
}

/* Dark toggle button */
.theme-toggle {
    position: absolute;
    right: 58px;
    top: 12px;
    background: white;
    padding: 6px 10px;
    border-radius: 8px;
    cursor: pointer;
    color: #0d6efd;
    font-weight: 600;
    transition: 0.3s;
    border: 1px solid #e5e7eb;
}

.theme-toggle:hover {
    background: #eef0f4;
}

/* In dark mode */
body.dark .theme-toggle {
    background: #161b22;
    border: 1px solid #30363d;
    color: white;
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
    box-shadow: 2px 0 10px rgba(0,0,0,0.1);
    transition: 0.3s;
}

/* DARK SIDEBAR */
body.dark .sidebar {
    background: #161b22;
}

/* Sidebar text */
.sidebar h2 {
    text-align: center;
    font-size: 20px;
    margin-bottom: 25px;
    font-weight: 600;
    color: #e5e7eb;
}

.sidebar a {
    display: flex;
    align-items: center;
    padding: 14px 22px;
    color: #d1d5db;
    font-size: 15px;
    text-decoration: none;
    margin: 6px;
    border-radius: 8px;
    transition: 0.25s;
    font-weight: 500;
}

/* Link hover */
.sidebar a:hover {
    background: #374151;
    color: white;
}

/* Dark mode link hover */
body.dark .sidebar a:hover {
    background: #21262d;
}

/* Active link */
.sidebar .active {
    background: #0d6efd;
    color: white;
}

/* Dark active */
body.dark .sidebar .active {
    background: #1f6feb;
}

/* MAIN CONTENT */
.content {
    margin-left: 260px;
    padding: 30px;
    width: calc(100% - 260px);
    transition: 0.3s;
}

/* Title */
.page-title {
    font-size: 26px;
    font-weight: 700;
    color: #0d6efd;
    margin-bottom: 25px;
}

body.dark .page-title {
    color: #58a6ff;
}

/* COURSE GRID */
.course-list {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 22px;
}

/* COURSE CARD */
.course-card {
    background: white;
    padding: 22px;
    border-radius: 14px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.07);
    transition: 0.25s;
}

/* Dark course card */
body.dark .course-card {
    background: #161b22;
    border: 1px solid #30363d;
}

/* Hover */
.course-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 12px 35px rgba(0,0,0,0.12);
}

body.dark .course-card:hover {
    box-shadow: 0 12px 35px rgba(255,255,255,0.06);
}

/* Course Title */
.course-title {
    font-size: 20px;
    font-weight: 700;
    color: #0d6efd;
}

body.dark .course-title {
    color: #58a6ff;
}

/* Description */
.course-description {
    font-size: 14px;
    color: #555;
    height: 60px;
    overflow: hidden;
}

body.dark .course-description {
    color: #c9d1d9;
}

/* Price */
.price {
    color: #16a34a;
    font-weight: 600;
    margin-bottom: 18px;
}

body.dark .price {
    color: #3fb950;
}

/* ENROLL BUTTON */
.btn-enroll {
    display: inline-block;
    padding: 10px 18px;
    background: #0d6efd;
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    transition: 0.25s;
}

.btn-enroll:hover {
    background: #0b5ed7;
}

/* Dark button */
body.dark .btn-enroll {
    background: #1f6feb;
}

body.dark .btn-enroll:hover {
    background: #1558b0;
}

</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">

    <div class="nav-left">
        Student Portal – Available Courses
    </div>

    <div class="nav-right">
        <div>Welcome, ${student.username}</div>
        <div>${student.email}</div>
    </div>

    <!-- DARK MODE BUTTON -->
    <div class="theme-toggle" onclick="toggleTheme()">
        🌙
    </div>

</div>

<div class="wrapper">

    <!-- Sidebar -->
    <div class="sidebar">

        <h2>Student Menu</h2>

        <a href="student-details" class="<c:if test='${activePage == "details"}'>active</c:if>">Student Details</a>

        <a href="goToAvailableCourses" class="<c:if test='${activePage == "available"}'>active</c:if>">Available Courses</a>

        <a href="alreadyEnrolled" class="<c:if test='${activePage == "enrolled"}'>active</c:if>">Your Enrolled Courses</a>

        <a href="pending-fees" class="<c:if test='${activePage == "pending"}'>active</c:if>">Pending Fees</a>

        <a href="certificate" class="<c:if test='${activePage == "certificate"}'>active</c:if>">Certificate Section</a>

        <a href="login" class="<c:if test='${activePage == "logout"}'>active</c:if>">Logout</a>

    </div>

    <!-- Main Content -->
    <div class="content">

        <h2 class="page-title">Available Courses</h2>

        <div class="course-list">

            <c:forEach var="c" items="${listofCourses}">
                <div class="course-card">

                    <h3 class="course-title">${c.courseName}</h3>

                    <p class="course-description">${c.courseDescription}</p>

                    <p class="price">Price: ₹${c.price}</p>

                    <a href="enroll?courseId=${c.id}" class="btn-enroll">Enroll Now</a>

                </div>
            </c:forEach>

        </div>

    </div>

</div>

<!-- DARK MODE TOGGLE SCRIPT -->
<script>
function toggleTheme() {
    document.body.classList.toggle("dark");

    // Change icon
    const btn = document.querySelector(".theme-toggle");
    btn.innerHTML = document.body.classList.contains("dark") ? "☀️" : "🌙";
}
</script>

</body>
</html>
