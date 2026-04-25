<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="db.Content, db.ContentDao, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Learning - Dashboard</title>
        <link rel="stylesheet" href="CSS/welcome.css">
    </head>
    <body>
        <header>
            <div class="user-info">
                <h1>Learning Hub</h1>
                <p>Expand your horizon, ${username}!</p>
            </div>
            <div class="btn-group">
                <a href="Welcome.jsp" class="btn btn-secondary">Dashboard</a>
                <form action="Logout" method="POST" style="margin: 0;">
                    <button type="submit" class="btn btn-primary">Logout</button>
                </form>
            </div>
        </header>

        <main class="content-section">
            <h2>Learning Content</h2>
            <%
                ContentDao dao = new ContentDao();
                java.util.List<Content> contents = dao.getContentByCategory("Learning");
                if (contents == null || contents.isEmpty()) {
            %>
                <div style="display: flex; justify-content: center; align-items: center; background: rgba(255,255,255,0.05); padding: 4rem; border-radius: 16px;">
                    <p style="font-size: 1.2rem; color: var(--text-muted);">No learning content added yet. <a href="addContent.jsp" style="color: var(--primary-light);">Add some content!</a></p>
                </div>
            <%
                } else {
                    for (Content c : contents) {
            %>
                <div style="margin-bottom: 3rem;">
                    <% if (c.getTitle() != null && !c.getTitle().trim().isEmpty()) { %>
                        <h3 style="margin-bottom: 1rem; font-size: 1.5rem;"><%= c.getTitle() %></h3>
                    <% } %>
                    <div class="video-wrapper">
                        <%= c.getEmbedCode() %>
                    </div>
                </div>
            <%
                    }
                }
            %>
        </main>
    </body>
</html>

