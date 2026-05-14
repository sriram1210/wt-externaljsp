<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Students' Records Management</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 30px 20px;
            color: #333;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
        }
        .page-title {
            text-align: center;
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 15px;
            color: #333;
        }
        .btn-create-wrapper {
            text-align: center;
            margin-bottom: 30px;
        }
        .btn-create {
            background-color: #1abc9c;
            color: white;
            padding: 8px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            display: inline-block;
        }
        .btn-create:hover {
            background-color: #16a085;
        }
        
        .table-card {
            background: white;
            padding: 20px;
            border-radius: 4px;
            border: 1px solid #ddd;
        }
        
        .table-controls {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            font-size: 13px;
            color: #666;
        }
        
        .table-controls select, .table-controls input {
            padding: 4px;
            border: 1px solid #ccc;
            border-radius: 3px;
            font-size: 13px;
            outline: none;
        }
        
        .table-controls input {
            margin-left: 5px;
            width: 150px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 12px;
            text-align: center;
        }
        
        th {
            background-color: #1abc9c;
            color: white;
            padding: 12px 10px;
            font-weight: 600;
            border: 1px solid #16a085;
            position: relative;
        }
        
        th:not(:nth-last-child(1)):not(:nth-last-child(2)) {
            cursor: pointer;
        }
        
        th:not(:nth-last-child(1)):not(:nth-last-child(2))::after {
            content: "\21F5"; /* Up down arrow */
            position: absolute;
            right: 8px;
            opacity: 0.7;
            font-size: 11px;
        }
        
        td {
            padding: 12px 10px;
            border: 1px solid #eee;
            color: #555;
            font-weight: 500;
        }
        
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        
        tr:hover {
            background-color: #f1f1f1;
        }
        
        .action-icon {
            color: #1abc9c;
            text-decoration: none;
            font-size: 16px;
        }
        
        .action-icon:hover {
            color: #16a085;
        }
        
        .table-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
            font-size: 12px;
            color: #777;
        }
        
        .pagination {
            display: flex;
            gap: 2px;
            align-items: center;
        }
        
        .page-btn {
            padding: 5px 10px;
            border: 1px solid #ddd;
            background: #fafafa;
            color: #555;
            cursor: pointer;
            text-decoration: none;
        }
        
        .page-btn:hover {
            background: #eee;
        }
        
        .page-btn.active {
            background-color: #e9ecef;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="page-title">Students' Records Management</div>
    
    <div class="btn-create-wrapper">
        <a href="new" class="btn-create">Create New</a>
    </div>
    
    <div class="table-card">
        <div class="table-controls">
            <div>
                Showing 
                <select>
                    <option>10</option>
                    <option>25</option>
                    <option>50</option>
                </select> 
                records
            </div>
            <div>
                Search: <input type="text">
            </div>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>Students' Fullname</th>
                    <th>Students' ID</th>
                    <th>Class</th>
                    <th>Email</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="student" items="${listStudent}">
                    <tr>
                        <td style="text-transform: uppercase;"><c:out value="${student.name}" /></td>
                        <td>SCI200<c:out value="${student.id}" /></td>
                        <td style="text-transform: uppercase;"><c:out value="${student.course}" /></td>
                        <td style="text-transform: uppercase;"><c:out value="${student.email}" /></td>
                        <td><a href="edit?id=<c:out value='${student.id}' />" class="action-icon" title="Edit">&#9998;</a></td>
                        <td><a href="delete?id=<c:out value='${student.id}' />" class="action-icon" title="Delete" onclick="return confirm('Are you sure?');">&#128465;</a></td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listStudent}">
                    <tr>
                        <td colspan="6" style="padding: 20px;">No student records found.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
        
        <div class="table-footer">
            <div>Showing records 1 to ${listStudent.size()} from a total of ${listStudent.size()} records</div>
            <div class="pagination">
                <a href="#" class="page-btn">Previous</a>
                <a href="#" class="page-btn active">1</a>
                <a href="#" class="page-btn">2</a>
                <a href="#" class="page-btn">Next</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>
