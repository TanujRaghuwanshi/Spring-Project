<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Content - Dashboard</title>
    <meta name="description" content="Share your favourite YouTube videos with the community.">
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
            <h1>Add <span>Content</span></h1>
            <p>Share your favourite YouTube videos across categories</p>
        </div>
        <div class="btn-group">
            <a href="Welcome.jsp" class="btn btn-secondary">&#8592; Dashboard</a>
        </div>
    </header>

    <div class="auth-container">
        <div class="auth-card" style="max-width: 620px;">
            <h2>Submit Content</h2>
            <p style="margin-top:0.4rem; margin-bottom:2rem;">
                Select a category and paste the YouTube embed code
            </p>

            <form action="AddContentServlet" method="POST">
                <div class="form-group">
                    <label for="category">Category</label>
                    <select id="category" name="category" class="form-input" required>
                        <option value="" disabled selected>Select a category</option>
                        <option value="Art">&#127912; Art</option>
                        <option value="Gaming">&#127918; Gaming</option>
                        <option value="Learning">&#128218; Learning</option>
                        <option value="Movies">&#127916; Movies</option>
                        <option value="Music">&#127925; Music</option>
                        <option value="Sports">&#9917; Sports</option>
                        <option value="Tech">&#128187; Tech</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="title">Title (Optional)</label>
                    <input type="text" id="title" name="title" class="form-input"
                           placeholder="Give your video a title">
                </div>

                <div class="form-group">
                    <label for="embedCode">YouTube Embed Code or URL</label>
                    <textarea id="embedCode" name="embedCode" class="form-input"
                              rows="4" placeholder="<iframe src='...'></iframe>" required></textarea>
                </div>

                <button type="submit" class="btn btn-teal"
                        style="width:100%; justify-content:center; margin-top:0.75rem; padding:0.9rem;">
                    &#43; Add Content
                </button>
            </form>
        </div>
    </div>
</body>
</html>
