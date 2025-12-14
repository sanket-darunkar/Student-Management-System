<%@ page import="java.util.List" %>
<%@ page import="com.entity.MainData" %>
<%@ page import="com.entity.Signup" %>

<!DOCTYPE html>
<html>
<head>
    <title>Your Enrolled Courses</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #eef1f5;
        }

        .welcome-text {
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 30px;
            color: #2f3542;
        }

        .course-card {
            border-radius: 14px;
            background: #ffffff;
            padding: 22px;
            margin-bottom: 20px;
            box-shadow: 0 6px 14px rgba(0,0,0,0.12);
            transition: all 0.3s ease;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 24px rgba(0,0,0,0.15);
        }

        .course-title {
            font-size: 20px;
            font-weight: 700;
            color: #1b6dc1;
            margin-bottom: 8px;
        }

        .course-desc {
            font-size: 15px;
            color: #555;
            line-height: 1.6;
        }
    </style>
</head>

<body class="container mt-5">

<%
    List<MainData> allData = (List<MainData>) request.getAttribute("allData");
    Signup student = (Signup) request.getAttribute("student");
%>

<!-- Warm Welcome Header -->
<h3 class="text-center welcome-text">
    Welcome, <%= student.getUsername() %>  
    <br>
    Here are the courses you're enrolled in
</h3>

<% if (allData == null || allData.isEmpty()) { %>

    <div class="alert alert-warning text-center p-3">
        You have not enrolled in any course yet.
    </div>

<% } else { %>

    <% for (MainData d : allData) { %>

        <div class="course-card">
            <div class="course-title"><%= d.getCourseName() %></div>

            <div class="course-desc">
                <% if (d.getCourseName() != null && !d.getCourseName().isEmpty()) { %>
                    <%= d.getCourseName()%>
                <% } else { %>
                    No description available for this course.
                <% } %>
            </div>
        </div>

    <% } %>

<% } %>

</body>
</html>
