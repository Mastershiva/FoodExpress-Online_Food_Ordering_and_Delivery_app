package com.Servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.DAO.MenuDAO;
import com.DAO.RestaurantDAO;
import com.DAOImpl.MenuDAOImpl;
import com.DAOImpl.RestaurantDAOImpl;
import com.model.Menu;
import com.model.Restaurant;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private RestaurantDAO restaurantDAO = new RestaurantDAOImpl();
    private MenuDAO menuDAO = new MenuDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String q = request.getParameter("q");
        String restIdParam = request.getParameter("restaurantId");
        int restId = 0;
        if (restIdParam != null && !restIdParam.isEmpty()) {
            try {
                restId = Integer.parseInt(restIdParam);
            } catch (NumberFormatException ignored) {}
        }

        if (q == null || q.trim().isEmpty()) {
            response.sendRedirect("restaurants");
            return;
        }
        q = q.trim();

        List<Restaurant> restaurantMatches;
        List<Menu> menuMatches;

        if (restId > 0) {
            // search only in one restaurant's menu
            restaurantMatches = null;
            menuMatches = menuDAO.searchByNameAndRestaurant(q, restId);
            request.setAttribute("searchRestaurant", restaurantDAO.findById(restId));
        } else {
            // global search
            restaurantMatches = restaurantDAO.findAll(); // simple filter in JSP
            menuMatches = menuDAO.searchByName(q);
        }

        request.setAttribute("keyword", q);
        request.setAttribute("restaurantMatches", restaurantMatches);
        request.setAttribute("menuMatches", menuMatches);

        request.getRequestDispatcher("searchResults.jsp").forward(request, response);
    }
}
