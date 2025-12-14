<%@page import="com.entity.Courses"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>

<%
    Courses course = (Courses) request.getAttribute("course");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Enrollment Success</title>

<!-- Bootstrap CSS -->
<link 
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
    rel="stylesheet">

<style>
    body {
        background: #f0f4f8;
        font-family: "Segoe UI", sans-serif;
    }

    .success-card {
        max-width: 600px;
        margin: 80px auto;
        padding: 40px;
        background: #ffffff;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        text-align: center;
        animation: fadeIn 0.6s ease-in-out;
    }

    h1 {
        color: #28a745;
        font-weight: 700;
    }

    h2 {
        color: #333;
        font-size: 22px;
        margin-top: 15px;
    }

    .btn-home {
        margin-top: 25px;
        background: #007bff;
        color: #fff;
        padding: 10px 20px;
        font-size: 16px;
        border-radius: 8px;
        text-decoration: none;
    }

    .btn-home:hover {
        background: #0056b3;
        color: #fff;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }
</style>

</head>
<body>

<div class="success-card">
    <img src="https://cdn-icons-png.flaticon.com/512/190/190411.png" 
         width="80" class="mb-3">

    <h1>Successfully Enrolled!</h1>

    <h2>You have successfully enrolled in:</h2>

    <h2 style="color:#007bff; font-weight:600;">
        <%= course != null ? course.getCourseName() : "Unknown Course" %>
    </h2>

    <a href="backToAvaCourses" class="btn-home">Go to Dashboard</a>
</div>

</body>
</html>
