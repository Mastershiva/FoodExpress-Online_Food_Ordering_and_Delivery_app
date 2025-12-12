package com.Servlet;

import java.io.IOException;
import java.util.Iterator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.DAO.MenuDAO;
import com.DAOImpl.MenuDAOImpl;
import com.model.Cart;
import com.model.CartItem;
import com.model.Menu;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MenuDAO menuDAO = new MenuDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
        }

        int menuId = Integer.parseInt(request.getParameter("menuId"));

        // handle cart updates from cart.jsp
        if ("increase".equals(action) || "decrease".equals(action) || "delete".equals(action)) {

            Iterator<CartItem> it = cart.getItems().iterator();
            while (it.hasNext()) {
                CartItem ci = it.next();
                if (ci.getMenuId() == menuId) {
                    if ("increase".equals(action)) {
                        ci.setQuantity(ci.getQuantity() + 1);
                    } else if ("decrease".equals(action)) {
                        int newQty = ci.getQuantity() - 1;
                        if (newQty <= 1) {
                            ci.setQuantity(1);   // do not go below 1
                        } else {
                            ci.setQuantity(newQty);
                        }
                    } else if ("delete".equals(action)) {
                        it.remove();           // remove item completely
                    }
                    break;
                }
            }

            session.setAttribute("cart", cart);
            response.sendRedirect("cart");
            return;
        }

        // default: add new item from menu.jsp (action is null or "add")
        int qty = Integer.parseInt(request.getParameter("qty"));

        Menu menu = menuDAO.findById(menuId);

        CartItem item = new CartItem();
        item.setMenuId(menu.getId());
        item.setItemName(menu.getItemName());
        item.setPrice(menu.getPrice());
        item.setQuantity(qty);

        cart.addItem(item);   // merges quantity if same menuId already exists
        session.setAttribute("cart", cart);

        response.sendRedirect("cart");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
}
