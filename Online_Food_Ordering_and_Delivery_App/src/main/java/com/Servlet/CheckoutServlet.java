package com.Servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.DAO.AddressDAO;
import com.DAOImpl.AddressDAOImpl;
import com.model.Address;
import com.model.Cart;
import com.model.User;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AddressDAO addressDAO = new AddressDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (user == null) {
            // remember we wanted checkout and force login
            session = request.getSession(true);
            session.setAttribute("redirectAfterLogin", "checkout");
            response.sendRedirect("login?redirect=checkout");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        List<Address> addresses = addressDAO.findByUser(user.getId());
        request.setAttribute("addresses", addresses);
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (user == null) {
            response.sendRedirect("login?redirect=checkout");
            return;
        }

        String selectedId = request.getParameter("addressId");

        if (selectedId == null || selectedId.isEmpty()) {
            request.setAttribute("error", "Please select a delivery address before continuing.");
            doGet(request, response);
            return;
        }

        int addrId = Integer.parseInt(selectedId);
        session.setAttribute("selectedAddressId", addrId);

        response.sendRedirect("payment.jsp");
    }
}
