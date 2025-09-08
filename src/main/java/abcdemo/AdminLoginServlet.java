package abcdemo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/adminLoginServlet")




public class AdminLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Example: Replace this with actual database validation
        if ("admin".equals(name) && "a@gmail.com".equals(email) && "123".equals(password)) {
            // Login successful, set session attribute
            HttpSession session = request.getSession();
            session.setAttribute("adminName", name);

            // Redirect to admin dashboard or homepage
            response.sendRedirect("adminDashboard.jsp");
        } else {
            // Login failed, redirect to login page with error
            response.sendRedirect("adminLogin.jsp?error=invalid_credentials");
        }
    }
}
