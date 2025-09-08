package abcdemo;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
@WebServlet("/SignupServlet1")
public class SignupServlet1 extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/user_manage";
    private static final String DB_USER = "root"; // Database username
    private static final String DB_PASSWORD = "232005"; // Database password

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Step 1: Load the JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Step 2: Establish a connection
            Connection connection = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Step 3: Create SQL query to insert or update user data
            String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?) " +
                         "ON DUPLICATE KEY UPDATE name = VALUES(name), password = VALUES(password)";
            PreparedStatement statement = connection.prepareStatement(sql);
            statement.setString(1, name);
            statement.setString(2, email);
            statement.setString(3, password);

            // Step 4: Execute the query
            int rowsAffected = statement.executeUpdate();

            if (rowsAffected > 0) {
                // Success: Create a session for the user
                request.getSession().setAttribute("userName", name);
                request.getSession().setAttribute("userEmail", email);

                // Redirect to index.jsp
                response.sendRedirect("index.jsp");
            } else {
                // Failure: Send error response
                response.getWriter().println("Signup failed. Please try again.");
            }

            // Step 5: Close resources
            statement.close();
            connection.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("An error occurred: " + e.getMessage());
        }
    }
}
