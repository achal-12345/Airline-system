package abcdemo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.*;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<Map<String, Object>> orders = (List<Map<String, Object>>) session.getAttribute("orders");

        // Initialize orders if not already set in the session
        if (orders == null) {
            orders = new ArrayList<>();
            Map<String, Object> order1 = new HashMap<>();
            order1.put("orderId", UUID.randomUUID().toString());
            order1.put("customerName", "John Doe");
            order1.put("finalPrice", 799.99);
            order1.put("status", "Success");
            order1.put("date", "2025-01-22");
            orders.add(order1);

            Map<String, Object> order2 = new HashMap<>();
            order2.put("orderId", UUID.randomUUID().toString());
            order2.put("customerName", "Jane Smith");
            order2.put("finalPrice", 499.99);
            order2.put("status", "Pending");
            order2.put("date", "2025-01-23");
            orders.add(order2);

            session.setAttribute("orders", orders);
        }

        // Forward to JSP
        request.getRequestDispatcher("orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<Map<String, Object>> orders = (List<Map<String, Object>>) session.getAttribute("orders");

        if (orders != null) {
            String orderId = request.getParameter("orderId");
            String newStatus = request.getParameter("status");

            for (Map<String, Object> order : orders) {
                if (order.get("orderId").equals(orderId)) {
                    order.put("status", newStatus); // Update status
                    break;
                }
            }

            session.setAttribute("orders", orders); // Save back to session
        }

        response.sendRedirect("OrderServlet");
    }
}
