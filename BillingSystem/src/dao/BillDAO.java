package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Bill;
import model.BillItem;

public class BillDAO {
    
    public int generateBill(Bill bill) {
        String sqlBill = "INSERT INTO bills (customer_id, total_amount) VALUES (?, ?)";
        String sqlItem = "INSERT INTO bill_items (bill_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        String sqlUpdateProduct = "UPDATE products SET quantity = quantity - ? WHERE id = ?";
        
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Insert Bill
            PreparedStatement psBill = conn.prepareStatement(sqlBill, Statement.RETURN_GENERATED_KEYS);
            psBill.setInt(1, bill.getCustomerId());
            psBill.setDouble(2, bill.getTotalAmount());
            psBill.executeUpdate();
            
            ResultSet rs = psBill.getGeneratedKeys();
            int billId = -1;
            if (rs.next()) {
                billId = rs.getInt(1);
            }
            
            // Insert Items and Update Stock
            PreparedStatement psItem = conn.prepareStatement(sqlItem);
            PreparedStatement psUpdate = conn.prepareStatement(sqlUpdateProduct);
            
            for (BillItem item : bill.getItems()) {
                psItem.setInt(1, billId);
                psItem.setInt(2, item.getProductId());
                psItem.setInt(3, item.getQuantity());
                psItem.setDouble(4, item.getPrice());
                psItem.addBatch();
                
                psUpdate.setInt(1, item.getQuantity());
                psUpdate.setInt(2, item.getProductId());
                psUpdate.addBatch();
            }
            
            psItem.executeBatch();
            psUpdate.executeBatch();
            
            conn.commit();
            return billId;
        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            e.printStackTrace();
            return -1;
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }

    public List<Bill> getAllBills() {
        List<Bill> list = new ArrayList<>();
        String sql = "SELECT b.*, c.name FROM bills b JOIN customers c ON b.customer_id = c.id ORDER BY b.date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Bill bill = new Bill(rs.getInt("id"), rs.getInt("customer_id"), rs.getDouble("total_amount"), rs.getTimestamp("date"));
                bill.setCustomerName(rs.getString("name"));
                list.add(bill);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
