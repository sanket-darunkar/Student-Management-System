<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ready To Login</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #74b9ff, #a29bfe);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        animation: fadeIn 0.7s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .box {
        background: #fff;
        padding: 40px 50px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 6px 20px rgba(0,0,0,0.2);
        width: 380px;
        animation: pop 0.5s ease;
    }

    @keyframes pop {
        from { transform: scale(0.9); opacity: 0; }
        to { transform: scale(1); opacity: 1; }
    }

    h1 {
        color: #2d3436;
        margin-bottom: 20px;
        font-size: 26px;
        font-weight: 600;
    }

    p {
        font-size: 15px;
        color: #636e72;
        margin-bottom: 25px;
    }

    .btn {
        display: inline-block;
        background: linear-gradient(90deg, #6c5ce7, #a29bfe);
        color: white;
        padding: 12px 25px;
        border-radius: 10px;
        text-decoration: none;
        font-weight: 600;
        font-size: 16px;
        transition: 0.3s;
    }

    .btn:hover {
        opacity: 0.9;
        transform: translateY(-2px);
        box-shadow: 0 4px 10px rgba(0,0,0,0.15);
    }
</style>

</head>
<body>

    <div class="box">
        <h1>You're All Set!</h1>
        <p>Your account has been created successfully.<br>Click below to log in.</p>
        <a href="login" class="btn">Proceed to Login</a>
    </div>

</body>
</html>
