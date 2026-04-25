

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SignupHandler")
public class SignupHandler extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        LoginDao dao = new LoginDao();
        String message;
        if (dao.register(username, password)) {
            message = "Signup successful! Please login.";
        } else {
            message = "Signup failed. Username may already exist.";
        }
        request.setAttribute("message", message);
        request.getRequestDispatcher("SignupResult.jsp").forward(request, response);
    }
}
