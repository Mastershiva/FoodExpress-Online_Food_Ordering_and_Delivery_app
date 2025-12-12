package com.Servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.DAO.OrderDAO;
import com.DAOImpl.OrderDAOImpl;
import com.model.Cart;
import com.model.CartItem;
import com.model.Order;
import com.model.OrderItem;
import com.model.User;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final OrderDAO orderDAO = new OrderDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("currentUser");
        Cart cart = (Cart) session.getAttribute("cart");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        String paymentMethod = request.getParameter("paymentMethod");

        // Build Order object
        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(cart.getTotal());
        order.setPaymentMethod(paymentMethod);
        order.setStatus("PLACED");

        List<OrderItem> orderItems = new ArrayList<>();
        for (CartItem ci : cart.getItems()) {
            OrderItem oi = new OrderItem();
            oi.setMenuId(ci.getMenuId());
            oi.setItemName(ci.getItemName());
            oi.setQuantity(ci.getQuantity());
            oi.setPrice(ci.getPrice());
            oi.setSubtotal(ci.getSubtotal());
            orderItems.add(oi);
        }
        order.setItems(orderItems);

        int orderId = orderDAO.save(order);

        // For invoice
        session.setAttribute("lastOrderCart", cart);

        String customerName  = user.getName();
        String customerPhone = user.getMobile();
        String customerAddr  = (String) session.getAttribute("selectedAddressText"); // optional

        session.setAttribute("customerName",   customerName);
        session.setAttribute("customerPhone",  customerPhone);
        session.setAttribute("customerAddress",customerAddr);
        session.setAttribute("paymentMethod",  paymentMethod);

        // clear main cart
        session.removeAttribute("cart");

        // data for orderSuccess.jsp
        request.setAttribute("orderId", orderId);
        request.setAttribute("paymentMethod", paymentMethod);
        request.setAttribute("total", order.getTotalAmount());
        request.setAttribute("customerName", customerName);
        request.setAttribute("customerPhone", customerPhone);
        request.setAttribute("customerAddress", customerAddr);

        request.getRequestDispatcher("orderSuccess.jsp").forward(request, response);
    }
}
