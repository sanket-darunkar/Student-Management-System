<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>

    body {
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #0d6efd, #2a62fd, #6a8cff);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        animation: bgShift 8s infinite alternate ease-in-out;
    }

    @keyframes bgShift {
        0% { background: linear-gradient(135deg, #0d6efd, #2a62fd); }
        100% { background: linear-gradient(135deg, #0038ff, #5357ff); }
    }

    /* Glass card */
    .login-container {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(14px);
        -webkit-backdrop-filter: blur(14px);
        padding: 45px 50px;
        border-radius: 20px;
        width: 380px;
        text-align: center;
        box-shadow: 0 10px 35px rgba(0,0,0,0.25);
        color: #fff;
        animation: fadeIn 1s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(25px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        margin-bottom: 25px;
        font-size: 28px;
        font-weight: 700;
    }

    input[type="text"], input[type="password"] {
        width: 92%;
        padding: 13px;
        margin: 12px 0;
        border-radius: 12px;
        font-size: 15px;
        border: none;
        outline: none;
        background: rgba(255, 255, 255, 0.85);
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    /* Login Button */
    input[type="submit"] {
        width: 100%;
        padding: 13px;
        background-color: #00cec9;
        color: white;
        border: none;
        border-radius: 30px;
        cursor: pointer;
        font-size: 17px;
        font-weight: 600;
        transition: 0.3s;
        margin-top: 15px;
        box-shadow: 0 6px 16px rgba(0,0,0,0.25);
    }

    input[type="submit"]:hover {
        background-color: #00b4af;
        transform: translateY(-3px);
    }

    /* SignUp Link */
    .signup-btn {
        margin-top: 20px;
        display: inline-block;
        text-decoration: none;
        color: #fff;
        font-weight: 600;
        opacity: 0.9;
        transition: 0.3s;
    }

    .signup-btn:hover {
        opacity: 1;
        text-decoration: underline;
    }

</style>

</head>
<body>

    <div class="login-container">
        <h2>Login</h2>

        <form action="loginSuccess" method="post">
            <input type="text" name="username" placeholder="Enter Username" required><br>
            <input type="password" name="password" placeholder="Enter Password" required><br>
            <input type="submit" value="Login">
        </form>

        <a href="signup" class="signup-btn">Don't have an account? Sign Up</a>
    </div>

</body>
</html>
