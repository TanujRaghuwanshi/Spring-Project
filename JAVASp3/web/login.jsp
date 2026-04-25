<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - Dashboard</title>
        <meta name="description" content="Sign in to your account to start exploring content.">
        <link rel="stylesheet" href="CSS/welcome.css">
    </head>
    <body class="auth-page">
        <div class="auth-container">
            <div class="auth-card">
                <h1>Welcome Back</h1>
                <p>Please enter your details to sign in</p>

                <form action="Login" method="POST">
                    <div class="form-group">
                        <label for="uname">Username</label>
                        <input type="text" id="uname" name="uname" class="form-input"
                               placeholder="Enter your username" required>
                    </div>

                    <div class="form-group">
                        <label for="upass">Password</label>
                        <input type="password" id="upass" name="upass" class="form-input"
                               placeholder="&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;" required>
                    </div>

                    <button type="submit" class="btn btn-primary"
                            style="width:100%; justify-content:center; padding:0.9rem; margin-top:0.5rem;">
                        Sign In &nbsp;&#8594;
                    </button>
                </form>

                <a href="Signup.jsp" class="auth-link">
                    New here? <span>Create an account</span>
                </a>
            </div>
        </div>
    </body>
</html>
