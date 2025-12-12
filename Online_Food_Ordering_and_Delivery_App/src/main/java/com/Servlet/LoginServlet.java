package com.Servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.DAO.UserDAO;
import com.DAOImpl.UserDAOImpl;
import com.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String redirect = request.getParameter("redirect");
        if (redirect != null && !redirect.isEmpty()) {
            request.setAttribute("redirect", redirect);
        }
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");
        String redirect = request.getParameter("redirect"); // may be null

        User user = userDAO.findByEmailAndPassword(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            // If there was a stored redirectAfterLogin, use that first
            String target = (String) session.getAttribute("redirectAfterLogin");
            if (target != null && !target.isEmpty()) {
                session.removeAttribute("redirectAfterLogin");
                response.sendRedirect(target);
                return;
            }

            // Otherwise, use redirect parameter if present
            if (redirect != null && !redirect.isEmpty()) {
                response.sendRedirect(redirect);
            } else {
                response.sendRedirect("restaurants");
            }

        } else {
            request.setAttribute("error", "Invalid email or password");
            request.setAttribute("redirect", redirect);
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
