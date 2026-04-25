<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sign Up - Dashboard</title>
        <meta name="description" content="Create a new account to start exploring content.">
        <link rel="stylesheet" href="CSS/welcome.css">
    </head>
    <body class="auth-page">
        <div class="auth-container">
            <div class="auth-card">
                <h1>Join Us</h1>
                <p>Create an account to start exploring</p>

                <form action="SignupHandler" method="POST">
                    <div class="form-group">
                        <label for="username">Username</label>
                        <input type="text" id="username" name="username" class="form-input"
                               placeholder="Choose a username" required>
                    </div>

                    <div class="form-group">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" class="form-input"
                               placeholder="Create a strong password" required>
                    </div>

                    <button type="submit" class="btn btn-teal"
                            style="width:100%; justify-content:center; padding:0.9rem; margin-top:0.5rem;">
                        Create Account &nbsp;&#8594;
                    </button>
                </form>

                <a href="login.jsp" class="auth-link">
                    Already have an account? <span>Sign in</span>
                </a>
            </div>
        </div>
    </body>
</html>
