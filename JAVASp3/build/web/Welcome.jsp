<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Welcome - Dashboard</title>
        <meta name="description" content="Explore your favourite content categories — Movies, Music, Gaming, Sports, Art, Tech and more.">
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
                <h1>Hello, <span>${username}</span> &#128075;</h1>
                <p>Discover and explore your favourite categories</p>
            </div>
            <div class="btn-group">
                <a href="Signup.jsp" class="btn btn-secondary">Sign Up</a>
                <form action="Logout" method="POST" style="margin: 0;">
                    <button type="submit" class="btn btn-primary">Logout</button>
                </form>
            </div>
        </header>

        <main>
            <div class="section-intro">
                <h2>What are you into today?</h2>
                <p>Pick a category and dive into handpicked content</p>
            </div>

            <div class="grid-container">

                <a href="Movies.jsp" class="category-card card-movies">
                    <div class="overlay" data-tag="&#127916; Cinema">
                        <div class="accent-bar"></div>
                        <h3>Movies</h3>
                        <p>Explore the latest blockbusters and cinematic gems.</p>
                    </div>
                </a>

                <a href="Learning.jsp" class="category-card card-learning">
                    <div class="overlay" data-tag="&#128218; Education">
                        <div class="accent-bar"></div>
                        <h3>Learning</h3>
                        <p>Expand your knowledge with curated educational content.</p>
                    </div>
                </a>

                <a href="Gaming.jsp" class="category-card card-gaming">
                    <div class="overlay" data-tag="&#127918; Gaming">
                        <div class="accent-bar"></div>
                        <h3>Gaming</h3>
                        <p>Level up your skills with the hottest gaming news.</p>
                    </div>
                </a>

                <a href="Music.jsp" class="category-card card-music">
                    <div class="overlay" data-tag="&#127925; Music">
                        <div class="accent-bar"></div>
                        <h3>Music</h3>
                        <p>Dive into the world of rhythm and melodies.</p>
                    </div>
                </a>

                <a href="Tech.jsp" class="category-card card-tech">
                    <div class="overlay" data-tag="&#128187; Technology">
                        <div class="accent-bar"></div>
                        <h3>Tech</h3>
                        <p>Stay updated with the latest in technology and gadgets.</p>
                    </div>
                </a>

                <a href="Sports.jsp" class="category-card card-sports">
                    <div class="overlay" data-tag="&#9917; Sports">
                        <div class="accent-bar"></div>
                        <h3>Sports</h3>
                        <p>Follow your favourite teams and athletes.</p>
                    </div>
                </a>

                <a href="Art.jsp" class="category-card card-art">
                    <div class="overlay" data-tag="&#127912; Art">
                        <div class="accent-bar"></div>
                        <h3>Art</h3>
                        <p>Immerse yourself in creativity and visual expression.</p>
                    </div>
                </a>

                <a href="addContent.jsp" class="category-card card-add-content">
                    <div class="overlay" data-tag="&#43; Contribute">
                        <div class="accent-bar"></div>
                        <h3>Add Content</h3>
                        <p>Share your own favourite YouTube videos with everyone.</p>
                    </div>
                </a>

            </div>
        </main>
    </body>
</html>
