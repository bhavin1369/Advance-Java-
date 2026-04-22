package org.example.billing.model;

import java.util.Date;
import java.util.List;
import org.example.billing.model.BillItem; // added import

public class Bill {
    private long id;
    private long customerId;
    private double totalAmount;
    private Date date;
    private List<BillItem> items;

    public Bill() {}

    public Bill(long id, long customerId, double totalAmount, Date date) {
        this.id = id;
        this.customerId = customerId;
        this.totalAmount = totalAmount;
        this.date = date;
    }

    public long getId() { return id; }
    public void setId(long id) { this.id = id; }
    public long getCustomerId() { return customerId; }
    public void setCustomerId(long customerId) { this.customerId = customerId; }
    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }
    public List<BillItem> getItems() { return items; }
    public void setItems(List<BillItem> items) { this.items = items; }
}
