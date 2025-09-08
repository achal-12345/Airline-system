package abcdemo;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;




@WebServlet("/CardServlet")
public class CardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // In-memory list to store cards (Replace with database in production)
    private List<Card> cards = new ArrayList<>();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Extract form data from request
        String title = request.getParameter("cardTitle");
        String description = request.getParameter("cardDescription");
        String price = request.getParameter("cardPrice");

        // Create a new Card object
        Card card = new Card(cards.size() + 1, title, description, Double.parseDouble(price));

        // Add the card to the list
        cards.add(card);

        // Send success message back to the client
        response.setContentType("application/json");
        response.getWriter().write("{\"message\": \"Card successfully added!\"}");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Send all cards as JSON
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        Gson gson = new Gson(); // Use Gson to serialize the list of cards
        out.print(gson.toJson(Map.of("cards", cards)));
        out.flush();
    }

    // Card class to represent a card object
    public static class Card {
        private int id;
        private String title;
        private String description;
        private double price;

        public Card(int id, String title, String description, double price) {
            this.id = id;
            this.title = title;
            this.description = description;
            this.price = price;
        }

        // Getters
        public int getId() { return id; }
        public String getTitle() { return title; }
        public String getDescription() { return description; }
        public double getPrice() { return price; }
    }
}
