<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Signup</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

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
        animation: bgShift 8s infinite alternate ease-in-out;
    }

    @keyframes bgShift {
        0% { background: linear-gradient(135deg, #0d6efd, #2a62fd); }
        100% { background: linear-gradient(135deg, #0038ff, #5357ff); }
    }

    /* FORM CARD */
    .signup-container {
        width: 420px;
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(14px);
        padding: 40px 45px;
        border-radius: 20px;
        box-shadow: 0 10px 35px rgba(0,0,0,0.25);
        animation: fadeIn 1s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(25px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        text-align: center;
        color: #fff;
        margin-bottom: 25px;
        font-size: 30px;
        font-weight: 700;
    }

    label {
        color: #f5f5f5;
        font-weight: 600;
        display: block;
        margin-bottom: 6px;
    }

    input[type="text"],
    input[type="password"],
    input[type="email"] {
        width: 100%;
        padding: 13px 15px;
        margin-bottom: 18px;
        border: none;
        border-radius: 12px;
        background: rgba(255,255,255,0.87);
        font-size: 15px;
        outline: none;
        transition: 0.3s;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    input:focus {
        transform: scale(1.02);
        box-shadow: 0 0 0 3px rgba(255,255,255,0.4);
    }

    .gender-group {
        margin-bottom: 20px;
    }

    .gender-group label {
        color: #f5f5f5;
        font-size: 15px;
    }

    .gender-group input {
        margin-right: 6px;
    }

    /* BUTTON */
    input[type="submit"] {
        width: 100%;
        padding: 13px;
        border: none;
        border-radius: 30px;
        background: linear-gradient(90deg, #00cec9, #00b894);
        color: white;
        font-size: 17px;
        font-weight: 600;
        cursor: pointer;
        box-shadow: 0 6px 16px rgba(0,0,0,0.25);
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        transform: translateY(-3px);
        background: linear-gradient(90deg, #00a093, #009b80);
    }

    /* LOGIN LINK */
    .login-link {
        display: block;
        text-align: center;
        margin-top: 18px;
        color: #ffffff;
        font-weight: 600;
        opacity: 0.9;
        text-decoration: none;
        transition: 0.3s;
    }

    .login-link:hover {
        opacity: 1;
        text-decoration: underline;
    }

</style>

</head>
<body>

<div class="signup-container">

    <h2>Create Account</h2>

    <form action="signupSuccessfully" method="post">

        <label>Username</label>
        <input type="text" name="username" placeholder="Enter username" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter email" required>

        <label>Address</label>
        <input type="text" name="address" placeholder="Enter address">

        <label>Phone Number</label>
        <input type="text" name="phoneNumber" placeholder="Enter phone number">

        <div class="gender-group">
            <label>Gender:</label>
            <input type="radio" name="gender" value="Male"> Male
            <input type="radio" name="gender" value="Female"> Female
            <input type="radio" name="gender" value="Other"> Other
        </div>

        <input type="submit" value="Sign Up">
    </form>

    <a href="login" class="login-link">Already have an account? Login</a>

</div>

</body>
</html>
