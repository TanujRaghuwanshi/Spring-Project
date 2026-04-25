import java.io.IOException;
import db.ContentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddContentServlet")
public class AddContentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String category = request.getParameter("category");
        String title = request.getParameter("title");
        String embedCode = request.getParameter("embedCode");

        ContentDao dao = new ContentDao();
        if (dao.addContent(category, title, embedCode)) {
            // Redirect to the category page to see the added content
            response.sendRedirect(category + ".jsp");
        } else {
            // Redirect back to addContent.jsp on failure
            response.sendRedirect("addContent.jsp?error=true");
        }
    }
}

