package abcdemo;

public class Item {
    private String name;
    private int price;

    // Constructor
    public Item(String name, int price) {
        this.name = name;
        this.price = price;
    }

    // Getter for name
    public String getName() {
        return name;
    }

    // Getter for price
    public int getPrice() {
        return price;
    }

    // (Optional) Setter for name
    public void setName(String name) {
        this.name = name;
    }

    // (Optional) Setter for price
    public void setPrice(int price) {
        this.price = price;
    }
}
