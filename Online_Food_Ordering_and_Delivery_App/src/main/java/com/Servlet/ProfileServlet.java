package com.Servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.DAO.AddressDAO;
import com.DAO.UserDAO;
import com.DAOImpl.AddressDAOImpl;
import com.DAOImpl.UserDAOImpl;
import com.model.Address;
import com.model.User;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAOImpl();
    private AddressDAO addressDAO = new AddressDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Address> addresses = addressDAO.findByUser(user.getId());

        request.setAttribute("user", user);
        request.setAttribute("addresses", addresses);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String formType = request.getParameter("formType");

        try {
            if ("mobile".equals(formType)) {
                String mobile = request.getParameter("mobile");
                user.setMobile(mobile);
                userDAO.updateMobile(user.getId(), mobile);
                session.setAttribute("currentUser", user);

            } else if ("address".equals(formType)) {
                Address a = new Address();
                a.setUserId(user.getId());
                a.setLabel(request.getParameter("label"));
                a.setLine1(request.getParameter("line1"));
                a.setLine2(request.getParameter("line2"));
                a.setCity(request.getParameter("city"));
                a.setState(request.getParameter("state"));
                a.setPincode(request.getParameter("pincode"));
                a.setDefaultAddress("on".equals(request.getParameter("makeDefault")));

                addressDAO.save(a);

            } else if ("setDefault".equals(formType)) {
                int addressId = Integer.parseInt(request.getParameter("addressId"));
                addressDAO.setDefault(user.getId(), addressId);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Could not update profile. Please try again.");
            doGet(request, response);
            return;
        }

        response.sendRedirect("profile");
    }
}
