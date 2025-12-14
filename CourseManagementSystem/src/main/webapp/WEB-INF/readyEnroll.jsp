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
<title>Ready to Enroll</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: #eef3f7;
    }
    .card {
        max-width: 600px;
        margin: 60px auto;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    }
    .btn-confirm {
        background:#28a745;
        color:white;
        width:100%;
        padding:12px;
        border-radius:8px;
        font-size:18px;
    }
    .btn-confirm:hover {
        background:#218838;
    }
</style>

</head>
<body>

<div class="card">
    <h2 class="text-center">Ready to Enroll</h2>
    <hr>

    <h3>Course: <span class="text-primary"><%= course.getCourseName() %></span></h3>

    <p><strong>:Course Name</strong> <%= course.getCourseName() %></p>
    <p><strong>Description:</strong> <%= course.getCourseDescription()%></p>
   

    <a href="confirm-enroll?courseId=<%= course.getId() %>" class="btn-confirm mt-4">
        Confirm Enrollment
    </a>
</div>

</body>
</html>
