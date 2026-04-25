<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tanishka.model.Student" %>
<%@ page import="com.tanishka.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Student Management</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <div>
                <h2>Welcome, <%= user.getUsername() %>!</h2>
                <p style="color: var(--text-secondary);">Student Management System</p>
            </div>
            <div class="header-actions">
                <a href="StudentServlet?action=new" class="btn btn-primary btn-sm">Add New Student</a>
                <a href="LogoutServlet" class="btn btn-danger btn-sm">Log Out</a>
            </div>
        </header>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Email</th>
                        <th>Course</th>
                        <th>Enrollment Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Student> listStudents = (List<Student>) request.getAttribute("listStudents");
                        if (listStudents != null && !listStudents.isEmpty()) {
                            for (Student student : listStudents) {
                    %>
                    <tr>
                        <td><%= student.getId() %></td>
                        <td><%= student.getFirstName() %></td>
                        <td><%= student.getLastName() %></td>
                        <td><%= student.getEmail() %></td>
                        <td><%= student.getCourse() %></td>
                        <td><%= student.getEnrollmentDate() %></td>
                        <td class="action-links">
                            <a href="StudentServlet?action=edit&id=<%= student.getId() %>" class="edit-link">Edit</a>
                            <a href="StudentServlet?action=delete&id=<%= student.getId() %>" class="delete-link" onclick="return confirm('Are you sure you want to delete this student?');">Delete</a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="7" style="text-align: center; color: var(--text-secondary);">No students found. Add a new student to get started.</td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
