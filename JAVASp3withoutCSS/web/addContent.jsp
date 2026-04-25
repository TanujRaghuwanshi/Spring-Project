<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Content</title>
    <link rel="stylesheet" href="CSS/welcome.css">
</head>
<body>
    <%
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");

        if (session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>

    <header>
        <div class="user-info">
            <h1>Add New Content</h1>
            <p>Share your favorite YouTube videos across different categories</p>
        </div>
        <div class="btn-group">
            <a href="Welcome.jsp" class="btn btn-secondary">Back to Dashboard</a>
        </div>
    </header>

    <div class="auth-container">
        <div class="auth-card" style="max-width: 600px;">
            <h2>Submit Content</h2>
            <p style="margin-top: 0.5rem; margin-bottom: 2rem; color: var(--text-muted);">Select a category and paste the YouTube embed code</p>
            <form action="AddContentServlet" method="POST">
                <div class="form-group">
                    <label for="category">Category</label>
                    <select id="category" name="category" class="form-input" required>
                        <option value="" disabled selected>Select a category</option>
                        <option value="Art">Art</option>
                        <option value="Gaming">Gaming</option>
                        <option value="Learning">Learning</option>
                        <option value="Movies">Movies</option>
                        <option value="Music">Music</option>
                        <option value="Sports">Sports</option>
                        <option value="Tech">Tech</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="title">Title (Optional)</label>
                    <input type="text" id="title" name="title" class="form-input" placeholder="Video Title">
                </div>
                
                <div class="form-group">
                    <label for="embedCode">YouTube Embed Code or URL</label>
                    <textarea id="embedCode" name="embedCode" class="form-input" rows="4" placeholder="<iframe src='...'></iframe>" required></textarea>
                </div>
                
                <button type="submit" class="btn btn-primary" style="width: 100%; justify-content: center; margin-top: 1rem;">Add Content</button>
            </form>
        </div>
    </div>
</body>
</html>
