package com.DAOImpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.DAO.OrderDAO;
import com.model.Order;
import com.model.OrderItem;
import com.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    private static final String INSERT_ORDER =
        "INSERT INTO orders(user_id, total_amount, payment_method, status) " +
        "VALUES(?,?,?,?)";

    private static final String INSERT_ITEM =
        "INSERT INTO order_item(order_id, menu_id, item_name, quantity, price, subtotal) " +
        "VALUES(?,?,?,?,?,?)";

    private static final String SELECT_BY_USER =
        "SELECT id, user_id, total_amount, payment_method, status, order_date " +
        "FROM orders WHERE user_id = ? ORDER BY order_date DESC";

    @Override
    public int save(Order order) {
        int orderId = 0;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement psOrder = con.prepareStatement(
                     INSERT_ORDER, Statement.RETURN_GENERATED_KEYS)) {

            con.setAutoCommit(false);

            psOrder.setInt(1, order.getUserId());
            psOrder.setDouble(2, order.getTotalAmount());
            psOrder.setString(3, order.getPaymentMethod());
            psOrder.setString(4, order.getStatus());
            psOrder.executeUpdate();

            try (ResultSet rs = psOrder.getGeneratedKeys()) {
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }
            }

            List<OrderItem> items = order.getItems();
            if (items != null && !items.isEmpty()) {
                try (PreparedStatement psItem = con.prepareStatement(INSERT_ITEM)) {
                    for (OrderItem it : items) {
                        psItem.setInt(1, orderId);
                        psItem.setInt(2, it.getMenuId());
                        psItem.setString(3, it.getItemName());
                        psItem.setInt(4, it.getQuantity());
                        psItem.setDouble(5, it.getPrice());
                        psItem.setDouble(6, it.getSubtotal());
                        psItem.addBatch();
                    }
                    psItem.executeBatch();
                }
            }

            con.commit();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orderId;
    }

    @Override
    public List<Order> findByUser(int userId) {
        List<Order> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_USER)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setTotalAmount(rs.getDouble("total_amount"));
                    o.setPaymentMethod(rs.getString("payment_method"));
                    o.setStatus(rs.getString("status"));
                    o.setOrderDate(rs.getTimestamp("order_date"));

                    list.add(o);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
}
