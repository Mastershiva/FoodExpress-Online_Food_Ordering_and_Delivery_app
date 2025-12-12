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

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MenuDAO menuDAO = new MenuDAOImpl();
    private RestaurantDAO restaurantDAO = new RestaurantDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // No auth check here: user can view menu without logging in
        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
        Restaurant restaurant = restaurantDAO.findById(restaurantId);
        List<Menu> items = menuDAO.findByRestaurant(restaurantId);

        request.setAttribute("restaurant", restaurant);
        request.setAttribute("menuItems", items);
        request.getRequestDispatcher("menu.jsp").forward(request, response);
    }
}
