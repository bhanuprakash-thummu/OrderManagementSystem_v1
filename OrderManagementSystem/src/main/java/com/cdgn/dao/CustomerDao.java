package com.cdgn.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.cdgn.connection.ConnectionManager;
import com.cdgn.model.CartItem;
import com.cdgn.model.Customer;
import com.cdgn.model.OrderDetails;

public class CustomerDao {

    private Connection con;

    // Constructor → open ONE single connection for entire checkout process
    public CustomerDao() throws ClassNotFoundException, SQLException {
        con = ConnectionManager.getConnection();
        con.setAutoCommit(false); // VERY IMPORTANT
    }

    // Save Customer details
    public int saveEmployee(Customer cus) throws SQLException {
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO customers(name, mobile, email) VALUES(?,?,?)",
            Statement.RETURN_GENERATED_KEYS
        );

        ps.setString(1, cus.getName());
        ps.setString(2, cus.getNumber());
        ps.setString(3, cus.getEmail());

        ps.executeUpdate();

        ResultSet rs = ps.getGeneratedKeys();
        rs.next();
        return rs.getInt(1); // return newly created customer_id
    }


    // Create order
    public int createOrder(int customerId) throws SQLException {
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO orders(customer_id, total_amount) VALUES(?, 0)",
            Statement.RETURN_GENERATED_KEYS
        );

        ps.setInt(1, customerId);
        ps.executeUpdate();

        ResultSet rs = ps.getGeneratedKeys();
        rs.next();
        return rs.getInt(1);
    }

    // Insert each cart item
    public void saveOrderItem(int orderId, CartItem item) throws SQLException {
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO order_items(order_id, name, price, quantity) VALUES(?,?,?,?)"
        );

        ps.setInt(1, orderId);
        ps.setString(2, item.getName());
        ps.setInt(3, item.getPrice());
        ps.setInt(4, item.getQuantity());

        ps.executeUpdate();
    }

    // Commit transaction
    public void commit() {
        try {
            con.commit();
            con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Rollback transaction
    public void rollback() {
        try {
            con.rollback();
            con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public void updateOrderTotal(int orderId, int totalAmount) throws SQLException {
        PreparedStatement ps = con.prepareStatement(
            "UPDATE orders SET total_amount = ? WHERE order_id = ?"
        );
        ps.setInt(1, totalAmount);
        ps.setInt(2, orderId);
        ps.executeUpdate();
    }

    public List<OrderDetails> getAllOrderDetails() throws SQLException {
        List<OrderDetails> list = new ArrayList<>();

        String sql = "SELECT o.order_id, o.total_amount, o.created_at, c.name AS customer_name, c.email, c.mobile, oi.name AS item_name, oi.quantity, oi.price FROM orders o LEFT JOIN customers c ON o.customer_id = c.id JOIN order_items oi ON oi.order_id = o.order_id ORDER BY o.order_id DESC";


        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            OrderDetails od = new OrderDetails();

            od.setOrderId(rs.getInt("order_id"));
            od.setTotalAmount(rs.getInt("total_amount"));
            od.setOrderDate(rs.getTimestamp("created_at"));

            od.setCustomerName(rs.getString("customer_name"));
            od.setCustomerEmail(rs.getString("email"));
            od.setCustomerPhone(rs.getString("mobile"));

            od.setItemName(rs.getString("item_name"));
            od.setQuantity(rs.getInt("quantity"));
            od.setPrice(rs.getInt("price"));

            list.add(od);
        }

        return list;
    }

	
 
    public boolean deleteOrder(int orderId) throws SQLException {
        // Delete order items first (foreign key dependency)
        PreparedStatement ps1 = con.prepareStatement(
            "DELETE FROM order_items WHERE order_id = ?"
        );
        ps1.setInt(1, orderId);
        ps1.executeUpdate();

        // Delete order
        PreparedStatement ps2 = con.prepareStatement(
            "DELETE FROM orders WHERE order_id = ?"
        );
        ps2.setInt(1, orderId);

        int rows = ps2.executeUpdate();
        return rows > 0;
    }




}
