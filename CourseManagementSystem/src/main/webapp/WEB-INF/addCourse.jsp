<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Course</title>

<!-- Bootstrap -->
<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
    /* GLOBAL */
    body {
        font-family: "Segoe UI", sans-serif;
        transition: 0.3s;
        background: #f7f9fc;
    }

    /* SIDEBAR (same as dashboard) */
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
        color: #fff;
        text-decoration: none;
        padding: 12px 18px;
        margin: 6px 12px;
        font-weight: 600;
        display: flex;
        align-items: center;
        border-radius: 10px;
        transition: 0.25s;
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

    /* NAVBAR (same as dashboard header) */
    .topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    /* FORM CARD */
    .form-card {
        background: white;
        padding: 35px;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        max-width: 700px;
    }

    .form-control {
        border-radius: 10px;
        padding: 12px;
    }

    .form-control:focus {
        border-color: #0d6efd;
        box-shadow: 0 0 0 0.15rem rgba(13,110,253,0.25);
    }

    .btn-custom {
        border-radius: 12px;
        padding: 12px;
        font-weight: 600;
    }

    /* DARK MODE */
    body.dark {
        background: #121212;
        color: white;
    }

    body.dark .sidebar {
        background: #1f1f1f;
    }

    body.dark .form-card {
        background: #1e1e1e;
        color: white;
    }

    body.dark .form-control {
        background: #2a2a2a;
        color: white;
        border-color: #444;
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

    <a href="addCourse" class="menu-link active">
        <i class="bi bi-plus-circle"></i><span class="menu-text">Add Course</span>
    </a>

    <a href="viewCourses" class="menu-link">
        <i class="bi bi-journal-text"></i><span class="menu-text">View Courses</span>
    </a>

    <a href="signup" class="menu-link">
        <i class="bi bi-person-plus"></i><span class="menu-text">Register Student</span>
    </a>

    <a href="viewStudents" class="menu-link">
        <i class="bi bi-people"></i><span class="menu-text">View Students</span>
    </a>

    <a href="#" onclick="openLogoutPopup()" class="menu-link">
        <i class="bi bi-box-arrow-right"></i><span class="menu-text">Logout</span>
    </a>

</div>

<!-- MAIN CONTENT -->
<div id="mainContent" class="main-content">

    <!-- TOP NAVBAR -->
    <div class="topbar mb-4">

        <h2 class="fw-bold">Add New Course</h2>

        <div class="d-flex align-items-center gap-3">

            <!-- Dark mode -->
            <button id="themeToggle" class="btn btn-outline-dark">
                <i class="bi bi-moon"></i>
            </button>

            <!-- Profile dropdown -->
            <div class="dropdown">
                <i class="bi bi-person-circle fs-3"
                   data-bs-toggle="dropdown" style="cursor:pointer;"></i>

                <ul class="dropdown-menu dropdown-menu-end">
                    <li><a class="dropdown-item" href="viewProfile"><i class="bi bi-person me-2"></i>View Profile</a></li>
                    <li><a class="dropdown-item" href="editProfile"><i class="bi bi-pencil me-2"></i>Edit Profile</a></li>
                    <li><hr class="dropdown-divider"></li>
                    <li><a class="dropdown-item text-danger" href="#" onclick="openLogoutPopup()"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                </ul>
            </div>

        </div>
    </div>

    <!-- ADD COURSE FORM -->
    <div class="form-card mx-auto">

        <form action="saveCourse" method="post">

            <label>Course Name</label>
            <input type="text" class="form-control mb-3" name="courseName" placeholder="Enter course name" required>

            <label>Description</label>
            <textarea class="form-control mb-3" name="courseDescription"
                      placeholder="Enter course description" rows="3" required></textarea>

            <label>Price (₹)</label>
            <input type="number" class="form-control mb-4" name="price" placeholder="Enter price" required>

            <button class="btn btn-primary btn-custom w-100">
                Save Course
            </button>

        </form>

    </div>

</div>

<!-- JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Sidebar collapse
    document.getElementById("toggleSidebar").onclick = () => {
        document.getElementById("sidebar").classList.toggle("collapsed");
        document.getElementById("mainContent").classList.toggle("collapsed");
    };

    // Dark mode
    document.getElementById("themeToggle").onclick = () => {
        document.body.classList.toggle("dark");
    };
</script>

</body>
</html>
