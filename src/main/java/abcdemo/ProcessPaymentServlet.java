package abcdemo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/ProcessPaymentServlet")
public class ProcessPaymentServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		 String productName = request.getParameter("productName");
	        String productPrice = request.getParameter("productPrice");
	        String customerName = request.getParameter("customerName");
	        String paymentMethod = request.getParameter("paymentMethod");

	        // Logic for payment processing (e.g., save to database)
	        
	        response.setContentType("text/html");
	        PrintWriter out = response.getWriter();
	        out.println("<h2>Payment Successful</h2>");
	        out.println("<p>Product: " + productName + "</p>");
	        out.println("<p>Price: ₹" + productPrice + "</p>");
	        out.println("<p>Customer: " + customerName + "</p>");
	        out.println("<p>Payment Method: " + paymentMethod + "</p>");
	    
	
	}

}
