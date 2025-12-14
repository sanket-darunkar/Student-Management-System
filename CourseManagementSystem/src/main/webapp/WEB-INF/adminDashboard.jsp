<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<!-- Bootstrap -->
<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
 href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
    body {
        font-family: "Segoe UI", sans-serif;
        transition: background 0.3s, color 0.3s;
    }

    /* Sidebar */
    .sidebar {
        height: 100vh;
        width: 260px;
        background: #0d6efd;
        padding-top: 20px;
        position: fixed;
        left: 0;
        top: 0;
        color: white;
        transition: 0.3s;
        overflow: hidden;
    }

    .sidebar.collapsed {
        width: 80px;
    }

    .sidebar-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0 18px;
    }

    .sidebar-header h3 {
        margin: 0;
        font-size: 22px;
        font-weight: 700;
        transition: opacity 0.3s;
    }

    .sidebar-header .toggle-btn {
        font-size: 24px;
        cursor: pointer;
    }

    .sidebar.collapsed h3,
    .sidebar.collapsed p,
    .sidebar.collapsed .menu-text {
        opacity: 0;
        pointer-events: none;
    }

    .menu-link {
        display: flex;
        align-items: center;
        padding: 12px 18px;
        margin: 8px 12px;
        color: #ffffff;
        text-decoration: none;
        background: transparent;
        border-radius: 10px;
        font-weight: 600;
        transition: 0.25s;
    }

    .menu-link i {
        font-size: 20px;
        width: 28px;
    }

    .menu-link:hover {
        background: rgba(255, 255, 255, 0.25);
    }

    .menu-link.active {
        background: rgba(255, 255, 255, 0.35);
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }

    /* Main content */
    .main-content {
        margin-left: 260px;
        padding: 30px;
        transition: 0.3s;
    }

    .main-content.collapsed {
        margin-left: 80px;
    }

    .content-card {
        background: white;
        border-radius: 20px;
        padding: 40px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        transition: background 0.3s, color 0.3s;
    }

    /* Dark Mode */
    body.dark {
        background: #121212;
        color: white;
    }

    body.dark .sidebar {
        background: #1f1f1f;
    }

    body.dark .content-card {
        background: #1e1e1e;
        color: white;
    }

    body.dark .menu-link {
        color: white;
    }

    /* LOGOUT POPUP */
    .logout-popup {
        display: none;
        position: fixed;
        inset: 0;
        background: rgba(0, 0, 0, 0.65);
        justify-content: center;
        align-items: center;
        z-index: 9999;
    }

    .logout-box {
        width: 300px;
        padding: 25px;
        background: white;
        border-radius: 10px;
        text-align: center;
    }

    body.dark .logout-box {
        background: #222;
        color: white;
    }
</style>

</head>
<body>

<!-- Sidebar -->
<div id="sidebar" class="sidebar">

    <div class="sidebar-header">
        <i id="sidebarToggle" class="bi bi-list toggle-btn"></i>
        <h3>Admin Panel</h3>
    </div>

    <p class="text-center mt-2">👋 Welcome Admin</p>

    <a href="addCourse" class="menu-link">
        <i class="bi bi-plus-circle"></i>
        <span class="menu-text">Add Course</span>
    </a>

    <a href="viewCourses" class="menu-link">
        <i class="bi bi-journal-text"></i>
        <span class="menu-text">View Courses</span>
    </a>

    <a href="signup" class="menu-link">
        <i class="bi bi-person-plus"></i>
        <span class="menu-text">Register Student</span>
    </a>

    <a href="viewStudents" class="menu-link">
        <i class="bi bi-people"></i>
        <span class="menu-text">View All Students</span>
    </a>

    <!-- FIXED LOGOUT -->
    <a href="javascript:void(0)" onclick="openLogoutPopup()" class="menu-link">
        <i class="bi bi-box-arrow-right"></i>
        <span class="menu-text">Logout</span>
    </a>
</div>

<!-- Main Content -->
<div id="mainContent" class="main-content">

    <div class="d-flex justify-content-between align-items-center">

        <h2 class="welcome-title">Admin Dashboard</h2>

        <div class="d-flex align-items-center gap-3">

            <!-- Dark / Light Toggle -->
            <button id="themeToggle" class="btn btn-outline-dark">
                <i class="bi bi-moon"></i>
            </button>

            <!-- Profile Dropdown -->
            <div class="dropdown">
                <i class="bi bi-person-circle fs-3 text-dark"
                   data-bs-toggle="dropdown"
                   style="cursor:pointer;"></i>

                <ul class="dropdown-menu dropdown-menu-end shadow">

                    <li>
                        <a class="dropdown-item" href="viewProfile">
                            <i class="bi bi-person me-2"></i> View Profile
                        </a>
                    </li>

                    <li>
                        <a class="dropdown-item" href="editProfile">
                            <i class="bi bi-pencil-square me-2"></i> Edit Profile
                        </a>
                    </li>

                    <li><hr class="dropdown-divider"></li>

                    <!-- FIXED DROPDOWN LOGOUT -->
                    <li>
                        <a class="dropdown-item text-danger" href="javascript:void(0)" onclick="openLogoutPopup()">
                            <i class="bi bi-box-arrow-right me-2"></i> Logout
                        </a>
                    </li>

                </ul>
            </div>

        </div>
    </div>

    <div class="content-card mt-4">
        <h3>Dashboard Overview</h3>
        <p class="mt-3">“Small progress each day leads to big results.”</p>
    </div>
</div>

<!-- LOGOUT POPUP -->
<div class="logout-popup" id="logoutPopup">
    <div class="logout-box">
        <h4>Confirm Logout</h4>
        <p class="mt-2">Are you sure you want to logout?</p>

        <div class="mt-3">
            <button class="btn btn-secondary" onclick="closeLogoutPopup()">Cancel</button>
            <a href="login" class="btn btn-danger">Logout</a>
        </div>
    </div>
</div>

<script>
// Sidebar toggle
document.getElementById("sidebarToggle").onclick = () => {
    document.getElementById("sidebar").classList.toggle("collapsed");
    document.getElementById("mainContent").classList.toggle("collapsed");
};

// Dark / Light toggle
document.getElementById("themeToggle").onclick = () => {
    document.body.classList.toggle("dark");
    document.getElementById("themeToggle").innerHTML =
        document.body.classList.contains("dark")
        ? '<i class="bi bi-sun"></i>'
        : '<i class="bi bi-moon"></i>';
};

// Highlight active page
const links = document.querySelectorAll(".menu-link");
const currentPage = window.location.pathname;
links.forEach(link => {
    if (link.getAttribute("href") && currentPage.includes(link.getAttribute("href"))) {
        link.classList.add("active");
    }
});

// Logout popup
function openLogoutPopup() {
    document.getElementById("logoutPopup").style.display = "flex";
}

function closeLogoutPopup() {
    document.getElementById("logoutPopup").style.display = "none";
}

// Close popup when clicking outside
document.getElementById("logoutPopup").addEventListener("click", function(e) {
    if (e.target === this) {
        closeLogoutPopup();
    }
});
</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
