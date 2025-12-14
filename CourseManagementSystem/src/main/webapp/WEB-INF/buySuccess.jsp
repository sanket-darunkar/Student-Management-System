<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Purchase Successful</title>

<!-- Bootstrap -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
    body {
        background: #f4f7fc;
        font-family: "Segoe UI", sans-serif;
    }

    .success-card {
        max-width: 500px;
        margin: 120px auto;
        background: white;
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0px 10px 30px rgba(0,0,0,0.1);
        text-align: center;
        animation: fadeIn 0.8s ease-in-out;
    }

    .checkmark {
        font-size: 60px;
        color: #28a745;
        animation: pop 0.5s ease-in-out;
    }

    h2 {
        font-weight: 700;
        color: #28a745;
        margin-top: 20px;
    }

    p {
        color: #555;
        font-size: 16px;
    }

    .btn-home {
        border-radius: 30px;
        padding: 12px 20px;
        margin-top: 25px;
        font-weight: 600;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes pop {
        0% { transform: scale(0.5); opacity: 0; }
        100% { transform: scale(1); opacity: 1; }
    }
</style>

</head>
<body>

<div class="success-card">
    <div class="checkmark">✔</div>
    <h2>Purchase Successful!</h2>
    <p>Your transaction has been completed successfully.</p>

    <a href="viewCourses" class="btn btn-success btn-home">Go to Courses</a>
</div>

</body>
</html>
