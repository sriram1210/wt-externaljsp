<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>DPED Dashboard - Add Student</title>
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap');
        body { font-family: 'Roboto', sans-serif; background-color: #f4f6f6; }
        .top-navbar { background-color: #148f77; height: 60px; color: white; }
        .top-navbar a { color: white; text-decoration: none; font-weight: 500; margin-left: 15px; }
        .sidebar { width: 250px; background-color: white; min-height: calc(100vh - 60px); border-right: 1px solid #eaeded; }
        .menu-item { padding: 15px 20px; display: block; color: #333; text-decoration: none; font-weight: 500; border-bottom: 1px solid #f9f9f9; }
        .menu-item:hover { background-color: #f0f3f4; color: #333; }
        .menu-group { background-color: #148f77; color: white; padding: 15px 20px; font-weight: 500; display: flex; justify-content: space-between; }
        .menu-group-item { display: block; padding: 12px 20px 12px 50px; color: #333; text-decoration: none; font-size: 14px; background-color: white; }
        .menu-group-item.active { background-color: #1abc9c; color: white; }
        .menu-group-item:hover:not(.active) { background-color: #f0f3f4; color: #333; }
        
        .breadcrumb-tabs { display: flex; margin-bottom: 20px; font-size: 13px; font-weight: 500;}
        .tab-custom { padding: 8px 25px; color: white; position: relative; clip-path: polygon(0 0, 90% 0, 100% 50%, 90% 100%, 0 100%, 10% 50%); margin-right: -15px; }
        .tab-dark { background-color: #424242; z-index: 3; }
        .tab-teal { background-color: #3498db; z-index: 2; padding-left: 35px; }
        .tab-pink { background-color: #e74c3c; z-index: 1; padding-left: 35px; clip-path: polygon(0 0, 100% 0, 100% 100%, 0 100%, 10% 50%); }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="top-navbar d-flex align-items-center justify-content-between px-4 shadow-sm">
        <div class="d-flex align-items-center gap-4">
            <div class="fw-bold fs-5 d-flex align-items-center gap-2">
                <span style="background: white; color: #148f77; padding: 2px 5px; border-radius: 4px;">&#127891;</span> DPED
            </div>
            <div>
                <a href="list">&#8962; Home</a>
                <a href="#">About us</a>
                <a href="#">Results</a>
            </div>
        </div>
        <!-- Removed search bar and profile info per user request -->
    </nav>

    <div class="d-flex">
        <!-- Sidebar -->
        <aside class="sidebar">
            <a href="#" class="menu-item">&#9638; Dashboard</a>
            <div class="menu-group">
                <span>&#128104;&#8205;&#127891; Student Management</span> <span>&#9660;</span>
            </div>
            <a href="list" class="menu-group-item">&#9776; Student List</a>
            <a href="new" class="menu-group-item active">&#10133; Add To Student</a>
        </aside>

        <!-- Main Content -->
        <main class="flex-grow-1 p-4">

            <!-- Form Card -->
            <div class="card border-0 shadow-sm mx-auto" style="max-width: 600px; margin-top: 2rem;">
                <div class="card-body p-5">
                    <h4 class="card-title mb-4 fw-bold">
                        <c:if test="${student != null}">Edit Student Information</c:if>
                        <c:if test="${student == null}">Register New Student</c:if>
                    </h4>
                    
                    <form action="<c:if test="${student != null}">update</c:if><c:if test="${student == null}">insert</c:if>" method="post">
                        <c:if test="${student != null}">
                            <input type="hidden" name="id" value="<c:out value='${student.id}' />" />
                        </c:if>

                        <div class="mb-3">
                            <label for="name" class="form-label fw-medium">Student Name</label>
                            <input type="text" class="form-control" id="name" name="name" value="<c:out value='${student.name}' />" required />
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label fw-medium">Birth Registration / Email</label>
                            <input type="email" class="form-control" id="email" name="email" value="<c:out value='${student.email}' />" required />
                        </div>

                        <div class="mb-4">
                            <label for="course" class="form-label fw-medium">Class</label>
                            <input type="text" class="form-control" id="course" name="course" value="<c:out value='${student.course}' />" required />
                        </div>

                        <div class="d-flex gap-3 pt-2">
                            <button type="submit" class="btn text-white px-4" style="background-color: #148f77;">Save Student</button>
                            <a href="list" class="btn btn-outline-secondary px-4">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
