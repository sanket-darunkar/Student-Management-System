<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Success</title>

<!-- Bootstrap -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
    body {
        background: linear-gradient(135deg, #6dd5ed, #2193b0);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: 'Poppins', sans-serif;
    }

    .card {
        border-radius: 20px;
        animation: fadeIn 0.6s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .success-icon {
        font-size: 70px;
        color: #2ecc71;
        animation: pop 0.4s ease-in-out;
    }

    @keyframes pop {
        0% { transform: scale(0); }
        80% { transform: scale(1.2); }
        100% { transform: scale(1); }
    }

    h1 {
        color: #2ecc71;
        font-weight: bold;
    }
</style>

</head>
<body>

<div class="container text-center">
    <div class="card shadow p-5 mx-auto" style="max-width: 450px;">
        
        <div class="success-icon">✔</div>
        <h1 class="mt-3">Course Added Successfully!</h1>
        <p class="text-muted mt-2">Your new course has been saved in the system.</p>

        <a href="adminDashboard" class="btn btn-primary mt-4 px-4 py-2">
            Back to Dashboard
        </a>
    </div>
</div>

</body>
</html>
