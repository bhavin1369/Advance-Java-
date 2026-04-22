package model;

import java.sql.Timestamp;
import java.util.List;

public class Bill {
    private int id;
    private int customerId;
    private String customerName; // Handy for display
    private double totalAmount;
    private Timestamp date;
    private List<BillItem> items;

    public Bill() {}

    public Bill(int id, int customerId, double totalAmount, Timestamp date) {
        this.id = id;
        this.customerId = customerId;
        this.totalAmount = totalAmount;
        this.date = date;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getCustomerId() { return customerId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    public Timestamp getDate() { return date; }
    public void setDate(Timestamp date) { this.date = date; }
    public List<BillItem> getItems() { return items; }
    public void setItems(List<BillItem> items) { this.items = items; }
}
