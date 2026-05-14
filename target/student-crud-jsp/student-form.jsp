<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Management Application</title>
    <style>
        :root {
            --primary: #4F46E5;
            --primary-hover: #4338CA;
            --bg-color: #F3F4F6;
            --card-bg: #FFFFFF;
            --text-main: #1F2937;
            --text-muted: #6B7280;
            --border-color: #D1D5DB;
            --focus-ring: rgba(79, 70, 229, 0.3);
            --danger: #EF4444;
        }

        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding: 2rem;
            display: flex;
            justify-content: center;
        }

        .container {
            width: 100%;
            max-width: 600px;
        }

        .card {
            background-color: var(--card-bg);
            border-radius: 0.5rem;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            padding: 2rem;
        }

        h2 {
            margin-top: 0;
            margin-bottom: 1.5rem;
            font-size: 1.5rem;
            font-weight: 600;
            color: var(--text-main);
            text-align: center;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            font-size: 0.875rem;
            color: var(--text-main);
        }

        input[type="text"], input[type="email"] {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid var(--border-color);
            border-radius: 0.375rem;
            font-size: 1rem;
            transition: border-color 0.15s ease-in-out, box-shadow 0.15s ease-in-out;
            box-sizing: border-box;
        }

        input[type="text"]:focus, input[type="email"]:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px var(--focus-ring);
        }

        .btn {
            display: inline-block;
            width: 100%;
            padding: 0.75rem 1rem;
            font-size: 1rem;
            font-weight: 500;
            border-radius: 0.375rem;
            text-align: center;
            text-decoration: none;
            cursor: pointer;
            border: none;
            transition: background-color 0.2s;
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
            margin-bottom: 1rem;
        }

        .btn-primary:hover {
            background-color: var(--primary-hover);
        }

        .btn-secondary {
            background-color: white;
            color: var(--text-main);
            border: 1px solid var(--border-color);
        }

        .btn-secondary:hover {
            background-color: #F9FAFB;
        }
        
        .error-message {
            color: var(--danger);
            font-size: 0.8rem;
            margin-top: 0.25rem;
            display: none;
        }

        .invalid input {
            border-color: var(--danger);
        }
        .invalid .error-message {
            display: block;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card">
        <h2>
            <c:if test="${student != null}">
                Edit Student
            </c:if>
            <c:if test="${student == null}">
                Add New Student
            </c:if>
        </h2>

        <c:if test="${student != null}">
            <form action="update" method="post" id="studentForm" onsubmit="return validateForm()">
        </c:if>
        <c:if test="${student == null}">
            <form action="insert" method="post" id="studentForm" onsubmit="return validateForm()">
        </c:if>

            <c:if test="${student != null}">
                <input type="hidden" name="id" value="<c:out value='${student.id}' />" />
            </c:if>

            <div class="form-group" id="group-name">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" value="<c:out value='${student.name}' />" placeholder="John Doe">
                <div class="error-message">Name is required and must be at least 3 characters.</div>
            </div>

            <div class="form-group" id="group-email">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" value="<c:out value='${student.email}' />" placeholder="john@example.com">
                <div class="error-message">Please enter a valid email address.</div>
            </div>

            <div class="form-group" id="group-course">
                <label for="course">Course</label>
                <input type="text" id="course" name="course" value="<c:out value='${student.course}' />" placeholder="Computer Science">
                <div class="error-message">Course is required.</div>
            </div>

            <button type="submit" class="btn btn-primary">Save Student</button>
            <a href="list" class="btn btn-secondary">Cancel</a>
        </form>
    </div>
</div>

<script>
    function validateForm() {
        let isValid = true;
        
        const nameInput = document.getElementById('name');
        const emailInput = document.getElementById('email');
        const courseInput = document.getElementById('course');
        
        const groupName = document.getElementById('group-name');
        const groupEmail = document.getElementById('group-email');
        const groupCourse = document.getElementById('group-course');
        
        // Reset styles
        groupName.classList.remove('invalid');
        groupEmail.classList.remove('invalid');
        groupCourse.classList.remove('invalid');
        
        // Validate Name
        if (nameInput.value.trim().length < 3) {
            groupName.classList.add('invalid');
            isValid = false;
        }
        
        // Validate Email
        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailPattern.test(emailInput.value.trim())) {
            groupEmail.classList.add('invalid');
            isValid = false;
        }
        
        // Validate Course
        if (courseInput.value.trim() === '') {
            groupCourse.classList.add('invalid');
            isValid = false;
        }
        
        return isValid;
    }
</script>

</body>
</html>
