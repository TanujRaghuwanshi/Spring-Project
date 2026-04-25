<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Signup Result - Dashboard</title>
        <link rel="stylesheet" href="CSS/welcome.css">
    </head>
    <body class="auth-page">
        <div class="auth-container">
            <div class="auth-card">
                <h1>Registration Status</h1>
                <p>${message}</p>
                
                <div style="margin-top: 2rem;">
                    <a href="login.jsp" class="btn btn-primary" style="justify-content: center;">
                        Back to Login
                    </a>
                </div>
            </div>
        </div>
    </body>
</html>
