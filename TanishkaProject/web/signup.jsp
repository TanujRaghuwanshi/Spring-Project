<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - Student Management</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container auth-container">
        <h2 class="text-center">Create Account</h2>
        
        <% 
            String error = request.getParameter("error");
            if ("failed".equals(error)) { 
        %>
            <div class="alert alert-error">Registration failed. Username might already exist.</div>
        <% } %>

        <form action="SignupServlet" method="post">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" class="form-control" required placeholder="Choose a username">
            </div>
            
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" class="form-control" required placeholder="Enter your email address">
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control" required placeholder="Create a strong password">
            </div>
            
            <button type="submit" class="btn btn-primary">Sign Up</button>
        </form>
        
        <div class="text-center">
            <p>Already have an account? <a href="login.jsp">Log in here</a></p>
        </div>
    </div>
</body>
</html>
