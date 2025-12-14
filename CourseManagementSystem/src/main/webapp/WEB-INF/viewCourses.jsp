<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Courses</title>

<!-- BOOTSTRAP -->
<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>

/* GLOBAL */
body {
    font-family: "Segoe UI", sans-serif;
    background: #f7f9fc;
    transition: 0.3s;
}

/* SIDEBAR (same as dashboard) */
.sidebar {
    height: 100vh;
    width: 260px;
    background: #0d6efd;
    color: white;
    position: fixed;
    left: 0;
    top: 0;
    padding-top: 20px;
    transition: 0.3s;
}

.sidebar.collapsed {
    width: 80px;
}

.sidebar-header {
    display: flex;
    justify-content: space-between;
    padding: 0 18px;
    align-items: center;
}

.sidebar-header h3 {
    margin: 0;
    font-size: 22px;
    font-weight: 700;
    transition: 0.3s;
}

.sidebar.collapsed h3,
.sidebar.collapsed p,
.sidebar.collapsed .menu-text {
    opacity: 0;
}

.menu-link {
    padding: 12px 18px;
    margin: 8px 12px;
    color: white;
    border-radius: 10px;
    font-weight: 600;
    display: flex;
    text-decoration: none;
    align-items: center;
    transition: 0.2s;
}

.menu-link:hover,
.menu-link.active {
    background: rgba(255,255,255,0.25);
}

.menu-link i {
    font-size: 20px;
    margin-right: 12px;
}

/* MAIN CONTENT */
.main-content {
    margin-left: 260px;
    padding: 30px;
    transition: 0.3s;
}

.main-content.collapsed {
    margin-left: 80px;
}

/* TOP NAVBAR */
.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

/* PAGE TITLE */
.page-title {
    font-size: 28px;
    font-weight: 700;
}

/* COURSE GRID */
.course-grid {
    margin-top: 25px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
    gap: 25px;
}

/* COURSE CARD */
.course-card {
    background: white;
    padding: 22px;
    border-radius: 16px;
    border: 1px solid rgba(0,0,0,0.08);
    box-shadow: 0 6px 20px rgba(0,0,0,0.05);
    transition: 0.25s;
}

.course-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 12px 28px rgba(0,0,0,0.1);
}

/* COURSE CONTENT */
.course-title {
    font-size: 20px;
    font-weight: 700;
}

.course-description {
    color: #555;
    margin: 8px 0 12px;
    min-height: 60px;
}

.price {
    color: #0d6efd;
    font-weight: 700;
    margin-bottom: 14px;
}

/* BUTTONS */
.action-btn {
    padding: 8px 14px;
    font-size: 14px;
    border-radius: 8px;
    color: white;
    border: none;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

.update-btn {
    background: #198754;
}

.delete-btn {
    background: #dc3545;
}

.action-btn:hover {
    opacity: 0.9;
    transform: scale(1.05);
}

/* DARK MODE */
body.dark {
    background: #121212;
    color: white;
}
body.dark .sidebar {
    background: #1f1f1f;
}
body.dark .course-card {
    background: #1e1e1e;
    border: 1px solid #333;
    color: white;
}
body.dark .course-description {
    color: #bbb;
}
body.dark .price {
    color: #4da3ff;
}

</style>

</head>
<body>

<!-- SIDEBAR -->
<div id="sidebar" class="sidebar">

    <div class="sidebar-header">
        <i id="toggleSidebar" class="bi bi-list fs-3"></i>
        <h3>Admin Panel</h3>
    </div>

    <p class="text-center mt-2">👋 Welcome Admin</p>

    <a href="adminDashboard" class="menu-link">
        <i class="bi bi-speedometer2"></i><span class="menu-text">Dashboard</span>
    </a>

    <a href="addCourse" class="menu-link">
        <i class="bi bi-plus-circle"></i><span class="menu-text">Add Course</span>
    </a>

    <a href="viewCourses" class="menu-link active">
        <i class="bi bi-journal-text"></i><span class="menu-text">View Courses</span>
    </a>

    <a href="signup" class="menu-link">
        <i class="bi bi-person-plus"></i><span class="menu-text">Register Student</span>
    </a>

    <a href="viewStudents" class="menu-link">
        <i class="bi bi-people"></i><span class="menu-text">View Students</span>
    </a>

    <a href="#" class="menu-link" onclick="openLogoutPopup()">
        <i class="bi bi-box-arrow-right"></i><span class="menu-text">Logout</span>
    </a>

</div>

<!-- MAIN CONTENT -->
<div id="mainContent" class="main-content">

    <!-- TOP NAVBAR -->
    <div class="topbar mb-4">

        <h2 class="page-title">All Courses</h2>

        <div class="d-flex align-items-center gap-3">

            <!-- Theme Toggle -->
            <button id="themeToggle" class="btn btn-outline-dark">
                <i class="bi bi-moon"></i>
            </button>

            <!-- Profile Dropdown -->
            <div class="dropdown">
                <i class="bi bi-person-circle fs-3" data-bs-toggle="dropdown"
                   style="cursor:pointer;"></i>

                <ul class="dropdown-menu dropdown-menu-end shadow">
                    <li><a class="dropdown-item" href="viewProfile"><i class="bi bi-person me-2"></i>View Profile</a></li>
                    <li><a class="dropdown-item" href="editProfile"><i class="bi bi-pencil me-2"></i>Edit Profile</a></li>
                    <li><hr class="dropdown-divider"></li>
                    <li><a class="dropdown-item text-danger" href="#" onclick="openLogoutPopup()"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                </ul>
            </div>

        </div>
    </div>

    <!-- COURSE GRID -->
    <div class="course-grid">

        <c:forEach var="c" items="${courses}">
        
            <div class="course-card">

                <h4 class="course-title">${c.courseName}</h4>
                <p class="course-description">${c.courseDescription}</p>
                <p class="price">₹${c.price}</p>

                <div class="d-flex gap-2">

                    <!-- UPDATE BUTTON -->
                    <a href="update/${c.id}">
                        <button class="action-btn update-btn">Update</button>
                    </a>

                    <!-- DELETE BUTTON -->
                    <a href="delete/${c.id}">
                        <button class="action-btn delete-btn">Delete</button>
                    </a>

                </div>

            </div>

        </c:forEach>

    </div>

</div>

<!-- BOOTSTRAP JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // SIDEBAR TOGGLE
    document.getElementById("toggleSidebar").onclick = () => {
        document.getElementById("sidebar").classList.toggle("collapsed");
        document.getElementById("mainContent").classList.toggle("collapsed");
    };

    // THEME TOGGLE
    document.getElementById("themeToggle").onclick = () => {
        document.body.classList.toggle("dark");
    };
</script>

</body>
</html>
