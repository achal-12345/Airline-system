package abcdemo;

public class Card {
    private int cardId;
    private String cardTitle;
    private String cardDescription;
    private double cardPrice;

    public Card(int cardId, String cardTitle, String cardDescription, double cardPrice) {
        this.cardId = cardId;
        this.cardTitle = cardTitle;
        this.cardDescription = cardDescription;
        this.cardPrice = cardPrice;
    }

    // Getters and Setters
    public int getCardId() { return cardId; }
    public void setCardId(int cardId) { this.cardId = cardId; }
    public String getCardTitle() { return cardTitle; }
    public void setCardTitle(String cardTitle) { this.cardTitle = cardTitle; }
    public String getCardDescription() { return cardDescription; }
    public void setCardDescription(String cardDescription) { this.cardDescription = cardDescription; }
    public double getCardPrice() { return cardPrice; }
    public void setCardPrice(double cardPrice) { this.cardPrice = cardPrice; }
}
