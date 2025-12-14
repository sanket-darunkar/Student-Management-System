<%@page import="com.entity.Courses"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Updated Course Form</title>

<!-- Bootstrap CDN -->
<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>
<body class="bg-light">

    <% Courses courses = (Courses) request.getAttribute("singleCourseData"); %>

    <div class="container mt-5">
        <div class="card shadow-lg p-4 mx-auto"
            style="max-width: 550px; border-radius: 15px;">
            
            <h2 class="text-center mb-4 text-primary fw-bold">Update Course</h2>

            <form action="updateSuccess" method="post">

                <!-- Hidden ID -->
                <input type="hidden" name="id" value="<%= courses.getId() %>" />

                <!-- Course Name -->
                <div class="mb-3">
                    <label class="form-label fw-semibold">Course Name</label>
                    <input type="text" 
                           class="form-control form-control-lg"
                           name="courseName"
                           value="<%= courses.getCourseName() %>"
                           placeholder="Enter course name" required>
                </div>

                <!-- Description -->
                <div class="mb-3">
                    <label class="form-label fw-semibold">Description</label>
                    <textarea class="form-control form-control-lg"
                              name="courseDescription"
                              rows="4"
                              placeholder="Enter detailed course description"
                              required><%= courses.getCourseDescription() %></textarea>
                </div>

                <!-- Price -->
                <div class="mb-3">
                    <label class="form-label fw-semibold">Price (₹)</label>
                    <input type="number"
                           class="form-control form-control-lg"
                           name="price"
                           value="<%= courses.getPrice() %>"
                           placeholder="Enter course price"
                           required>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="btn btn-primary btn-lg w-100 mt-2">
                    Save Changes
                </button>

            </form>
        </div>
    </div>

</body>
</html>
