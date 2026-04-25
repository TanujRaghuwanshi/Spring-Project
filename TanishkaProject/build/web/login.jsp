<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Student Management</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container auth-container">
        <h2 class="text-center">Welcome Back</h2>
        
        <% 
            String error = request.getParameter("error");
            String success = request.getParameter("success");
            if ("invalid".equals(error)) { 
        %>
            <div class="alert alert-error">Invalid username or password.</div>
        <% } else if ("registered".equals(success)) { %>
            <div class="alert alert-success">Registration successful! Please login.</div>
        <% } %>

        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" class="form-control" required placeholder="Enter your username">
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control" required placeholder="Enter your password">
            </div>
            
            <button type="submit" class="btn btn-primary">Sign In</button>
        </form>
        
        <div class="text-center">
            <p>Don't have an account? <a href="signup.jsp">Create one here</a></p>
        </div>
    </div>
</body>
</html>
