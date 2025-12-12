package com.Servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.DAO.UserDAO;
import com.DAOImpl.UserDAOImpl;
import com.model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name  = request.getParameter("name");
        String email = request.getParameter("email");
        String pass  = request.getParameter("password");
        String redirect = request.getParameter("redirect"); // may be null

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(pass);

        boolean ok = userDAO.save(user);
        if (ok) {
            if (redirect == null || redirect.isEmpty()) {
                redirect = "restaurants";
            }
            // go back to login, keeping the target page
            response.sendRedirect("login?redirect=" + redirect);
        } else {
            request.setAttribute("error", "Registration failed. Try again.");
            request.setAttribute("redirect", redirect);
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
