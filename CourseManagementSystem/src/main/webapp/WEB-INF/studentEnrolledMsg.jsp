<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Already Enrolled</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        background: #f3f6fc;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        transition: 0.3s;
    }

    /* Dark Mode */
    body.dark {
        background: #0d1117;
        color: white;
    }

    .box {
        background: white;
        padding: 40px 50px;
        border-radius: 18px;
        text-align: center;
        box-shadow: 0 10px 30px rgba(0,0,0,0.12);
        width: 420px;
        transition: 0.3s;
    }

    body.dark .box {
        background: #161b22;
        border: 1px solid #30363d;
        box-shadow: 0 10px 35px rgba(255,255,255,0.05);
    }

    .emoji {
        font-size: 55px;
        margin-bottom: 10px;
    }

    h2 {
        font-size: 26px;
        margin-bottom: 12px;
        font-weight: 700;
        color: #0d6efd;
    }

    body.dark h2 {
        color: #58a6ff;
    }

    p {
        font-size: 15px;
        color: #444;
        margin-bottom: 25px;
    }

    body.dark p {
        color: #d1d5db;
    }

    .btn-back {
        display: inline-block;
        padding: 12px 25px;
        background: #0d6efd;
        color: white;
        text-decoration: none;
        font-size: 15px;
        border-radius: 10px;
        font-weight: 600;
        transition: 0.3s;
    }

    .btn-back:hover {
        background: #0b5ed7;
        transform: translateY(-2px);
    }

    body.dark .btn-back {
        background: #1f6feb;
    }

    body.dark .btn-back:hover {
        background: #388bfd;
    }

    /* Theme toggle button */
    .theme-toggle {
        position: absolute;
        top: 20px;
        right: 20px;
        background: white;
        color: #0d6efd;
        padding: 8px 12px;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
        border: 1px solid #e5e7eb;
        transition: 0.3s;
    }

    body.dark .theme-toggle {
        background: #161b22;
        color: white;
        border: 1px solid #30363d;
    }
</style>

</head>
<body>

<div class="theme-toggle" onclick="toggleTheme()">🌙</div>

<div class="box">
    <div class="emoji">⚠️</div>

    <h2>Already Enrolled Buddy!</h2>

    <p>You have already enrolled in this course.  
       Explore more courses or check your enrolled list.</p>

    <a href="goToAvailableCourses" class="btn-back">Back to Courses</a>
</div>

<script>
function toggleTheme() {
    document.body.classList.toggle("dark");
    document.querySelector(".theme-toggle").innerHTML =
        document.body.classList.contains("dark") ? "☀️" : "🌙";
}
</script>

</body>
</html>
