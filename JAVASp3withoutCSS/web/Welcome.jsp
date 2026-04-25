<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Welcome - Dashboard</title>
        <link rel="stylesheet" href="CSS/welcome.css">
    </head>
    <body>

        <%
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setHeader("Expires", "0");

            if (session.getAttribute("username") == null) {
                response.sendRedirect("login.jsp");
                return; // Added return to stop execution after redirect
            }
        %>

        <header>
            <div class="user-info">
                <h1>Welcome, ${username}!</h1>
                <p>Discover and explore your favorite categories</p>
            </div>
            <div class="btn-group">
                <a href="Signup.jsp" class="btn btn-secondary">Sign Up</a>
                <form action="Logout" method="POST" style="margin: 0;">
                    <button type="submit" class="btn btn-primary">Logout</button>
                </form>
            </div>
        </header>

        <main class="grid-container">
            <a href="Movies.jsp" class="category-card card-movies">
                <div class="overlay">
                    <h3>Movies</h3>
                    <p>Explore the latest blockbusters and cinematic gems.</p>
                </div>
            </a>

            <a href="Learning.jsp" class="category-card card-learning">
                <div class="overlay">
                    <h3>Learning</h3>
                    <p>Expand your knowledge with curated educational content.</p>
                </div>
            </a>

            <a href="Gaming.jsp" class="category-card card-gaming">
                <div class="overlay">
                    <h3>Gaming</h3>
                    <p>level up your skills with the hottest gaming news.</p>
                </div>
            </a>

            <a href="Music.jsp" class="category-card card-music">
                <div class="overlay">
                    <h3>Music</h3>
                    <p>Dive into the world of rhythm and melodies.</p>
                </div>
            </a>

            <a href="Tech.jsp" class="category-card card-tech">
                <div class="overlay">
                    <h3>Tech</h3>
                    <p>Stay updated with the latest in technology and gadgets.</p>
                </div>
            </a>

            <a href="Sports.jsp" class="category-card card-sports">
                <div class="overlay">
                    <h3>Sports</h3>
                    <p>Follow your favorite teams and athletes.</p>
                </div>
            </a>

            <a href="Art.jsp" class="category-card card-art">
                <div class="overlay">
                    <h3>Art</h3>
                    <p>Immerse yourself in creativity and visual expression.</p>
                </div>
            </a>

            <a href="addContent.jsp" class="category-card card-add-content">
                <div class="overlay">
                    <h3>Add Content</h3>
                    <p>Add your own content to share with others.</p>
                </div>
            </a>
        </main>
    </body>
</html>
