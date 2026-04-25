<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tanishka.model.Student" %>
<%@ page import="com.tanishka.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Student student = (Student) request.getAttribute("student");
    boolean isEdit = (student != null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= isEdit ? "Edit Student" : "Add New Student" %> - Student Management</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container auth-container">
        <header style="margin-bottom: 20px; padding-bottom: 10px;">
            <h2><%= isEdit ? "Edit Student" : "Add New Student" %></h2>
            <a href="StudentServlet?action=list" class="btn btn-sm" style="background: rgba(255,255,255,0.1); color: white;">Back to List</a>
        </header>

        <form action="StudentServlet" method="post">
            <input type="hidden" name="action" value="<%= isEdit ? "update" : "insert" %>">
            <% if (isEdit) { %>
                <input type="hidden" name="id" value="<%= student.getId() %>">
            <% } %>

            <div class="form-group">
                <label for="firstName">First Name</label>
                <input type="text" id="firstName" name="firstName" class="form-control" required 
                       value="<%= isEdit ? student.getFirstName() : "" %>">
            </div>
            
            <div class="form-group">
                <label for="lastName">Last Name</label>
                <input type="text" id="lastName" name="lastName" class="form-control" required 
                       value="<%= isEdit ? student.getLastName() : "" %>">
            </div>
            
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" class="form-control" required 
                       value="<%= isEdit ? student.getEmail() : "" %>">
            </div>
            
            <div class="form-group">
                <label for="course">Course</label>
                <select id="course" name="course" class="form-control" required>
                    <option value="" disabled <%= !isEdit ? "selected" : "" %>>Select a course</option>
                    <%
                        String[] courses = {"java", "operating system", "DBMS", "IWT"};
                        for (String c : courses) {
                            String selected = (isEdit && c.equals(student.getCourse())) ? "selected" : "";
                    %>
                    <option value="<%= c %>" <%= selected %>><%= c %></option>
                    <% } %>
                </select>
            </div>
            
            <div class="form-group">
                <label for="enrollmentDate">Enrollment Date</label>
                <input type="date" id="enrollmentDate" name="enrollmentDate" class="form-control" required 
                       value="<%= isEdit ? student.getEnrollmentDate().toString() : "" %>">
            </div>
            
            <button type="submit" class="btn btn-primary" style="margin-top: 10px;">
                <%= isEdit ? "Update Student" : "Save Student" %>
            </button>
        </form>
    </div>
</body>
</html>
