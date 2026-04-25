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
                <h1>&#128218; Learning <span>Hub</span></h1>
                <p>Expand your horizon, ${username}!</p>
            </div>
            <div class="btn-group">
                <a href="Welcome.jsp" class="btn btn-secondary">&#8592; Dashboard</a>
                <form action="Logout" method="POST" style="margin: 0;">
                    <button type="submit" class="btn btn-primary">Logout</button>
                </form>
            </div>
        </header>

        <main>
            <div class="content-section">
                <h2>Learning Content</h2>
                <%
                    ContentDao dao = new ContentDao();
                    java.util.List<Content> contents = dao.getContentByCategory("Learning");
                    if (contents == null || contents.isEmpty()) {
                %>
                    <div class="empty-state">
                        <p style="font-size:2.5rem;">&#128218;</p>
                        <p>No learning content added yet.</p>
                        <a href="addContent.jsp">Add some content!</a>
                    </div>
                <%
                    } else {
                        for (Content c : contents) {
                %>
                    <div class="video-item">
                        <% if (c.getTitle() != null && !c.getTitle().trim().isEmpty()) { %>
                            <h3><%= c.getTitle() %></h3>
                        <% } %>
                        <div class="video-wrapper">
                            <%= c.getEmbedCode() %>
                        </div>
                    </div>
                <%
                        }
                    }
                %>
            </div>
        </main>
    </body>
</html>
