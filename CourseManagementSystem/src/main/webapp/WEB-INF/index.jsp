<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Course Management System</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

<style>

    body {
        margin: 0;
        padding: 0;
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #0d6efd, #2a62fd, #6a8cff);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        overflow: hidden;
        animation: bgAnimation 8s infinite alternate ease-in-out;
    }

    @keyframes bgAnimation {
        0% { background: linear-gradient(135deg, #0d6efd, #2a62fd); }
        100% { background: linear-gradient(135deg, #0038ff, #5357ff); }
    }

    /* MAIN CARD */
    .container {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(12px);
        padding: 55px 65px;
        border-radius: 22px;
        text-align: center;
        box-shadow: 0 10px 35px rgba(0,0,0,0.25);
        max-width: 450px;
        width: 90%;
        animation: fadeIn 1s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h1 {
        font-size: 28px;
        font-weight: 700;
        color: #fff;
        margin-bottom: 15px;
    }

    p {
        color: #f2f2f2;
        margin-bottom: 30px;
        font-size: 15px;
    }

    /* BUTTONS */
    .btn {
        display: block;
        text-decoration: none;
        background: #ffffff;
        color: #0d47a1;
        padding: 12px 18px;
        border-radius: 14px;
        margin: 12px 0;
        font-size: 17px;
        font-weight: 600;
        transition: 0.3s ease;
        box-shadow: 0 5px 15px rgba(0,0,0,0.15);
    }

    .btn:hover {
        transform: translateY(-3px);
        background: #f0f3ff;
    }

    /* FOOTER */
    .footer {
        margin-top: 25px;
        font-size: 13px;
        color: #f1f1f1b8;
    }

</style>

</head>
<body>

    <div class="container">
        
        <h1>Course Management System</h1>
        <p>Effortlessly manage courses, students, and dashboard tools.</p>

        <a href="login" class="btn">Login</a>
        <a href="signup" class="btn">Signup</a>

        <div class="footer">© 2025 Course Portal by Sanket Darunkar</div>
    </div>

</body>
</html>
