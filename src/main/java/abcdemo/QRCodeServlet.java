package abcdemo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import java.io.IOException;

@WebServlet("/QRCodeServlet")
public class QRCodeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String paymentData = "upi://pay?pa=your-vpa@bank&pn=Your Name&mc=1234&tid=txn123&tr=order123&tn=Test Payment&am=500.00&cu=INR";
        try {
            byte[] qrCodeImage = QRCodeGenerator.generateQRCodeImage(paymentData, 300, 300);
            response.setContentType("image/png");
            response.getOutputStream().write(qrCodeImage);
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to generate QR code.");
        }
    }
}





































