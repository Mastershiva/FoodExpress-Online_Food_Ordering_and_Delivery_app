package com.Servlet;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.DAO.RestaurantDAO;
import com.DAOImpl.RestaurantDAOImpl;
import com.model.Restaurant;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private RestaurantDAO restaurantDAO = new RestaurantDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Restaurant> list = restaurantDAO.findAll();
        request.setAttribute("restaurants", list);
        request.getRequestDispatcher("restaurant.jsp").forward(request, response);
    }
}
	