package org.example.billing.dao;

import org.example.billing.model.Bill;
import org.example.billing.model.BillItem;
import org.example.billing.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class BillDAO {
    public long create(Bill bill) {
        String sql = "INSERT INTO bills (customer_id, total_amount, date) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setLong(1, bill.getCustomerId());
            ps.setDouble(2, bill.getTotalAmount());
            ps.setTimestamp(3, new Timestamp(bill.getDate().getTime()));
            int rows = ps.executeUpdate();
            if (rows == 1) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        long billId = keys.getLong(1);
                        // insert items
                        if (bill.getItems() != null) {
                            insertItems(conn, billId, bill.getItems());
                        }
                        return billId;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    private void insertItems(Connection conn, long billId, List<BillItem> items) throws SQLException {
        String sql = "INSERT INTO bill_items (bill_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (BillItem it : items) {
                ps.setLong(1, billId);
                ps.setLong(2, it.getProductId());
                ps.setInt(3, it.getQuantity());
                ps.setDouble(4, it.getPrice());
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    public List<Bill> listAll() {
        List<Bill> list = new ArrayList<>();
        String sql = "SELECT id, customer_id, total_amount, date FROM bills ORDER BY date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Bill b = new Bill();
                b.setId(rs.getLong("id"));
                b.setCustomerId(rs.getLong("customer_id"));
                b.setTotalAmount(rs.getDouble("total_amount"));
                b.setDate(new Date(rs.getTimestamp("date").getTime()));
                list.add(b);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Bill findById(long id) {
        String sql = "SELECT id, customer_id, total_amount, date FROM bills WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Bill b = new Bill();
                    b.setId(rs.getLong("id"));
                    b.setCustomerId(rs.getLong("customer_id"));
                    b.setTotalAmount(rs.getDouble("total_amount"));
                    b.setDate(new Date(rs.getTimestamp("date").getTime()));
                    b.setItems(getItems(conn, id));
                    return b;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private List<BillItem> getItems(Connection conn, long billId) throws SQLException {
        List<BillItem> items = new ArrayList<>();
        String sql = "SELECT id, bill_id, product_id, quantity, price FROM bill_items WHERE bill_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, billId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BillItem it = new BillItem();
                    it.setId(rs.getLong("id"));
                    it.setBillId(rs.getLong("bill_id"));
                    it.setProductId(rs.getLong("product_id"));
                    it.setQuantity(rs.getInt("quantity"));
                    it.setPrice(rs.getDouble("price"));
                    items.add(it);
                }
            }
        }
        return items;
    }
}
