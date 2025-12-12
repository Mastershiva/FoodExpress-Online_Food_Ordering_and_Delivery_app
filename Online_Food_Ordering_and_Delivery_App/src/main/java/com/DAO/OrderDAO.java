package com.DAO;

import java.util.List;
import com.model.Order;

public interface OrderDAO {

    // save new order and return generated id
    int save(Order order);

    // fetch all orders for a user (order history)
    List<Order> findByUser(int userId);
}
