package com.DAOImpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.DAO.MenuDAO;
import com.model.Menu;
import com.util.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    private static final String FIND_BY_RESTAURANT =
        "SELECT id, restaurant_id, item_name, category, price, image_path " +
        "FROM menu WHERE restaurant_id=?";

    private static final String FIND_BY_ID =
        "SELECT id, restaurant_id, item_name, category, price, image_path " +
        "FROM menu WHERE id=?";

    private static final String SEARCH_ALL =
        "SELECT id, restaurant_id, item_name, category, price, image_path " +
        "FROM menu WHERE item_name LIKE ?";

    private static final String SEARCH_BY_REST =
        "SELECT id, restaurant_id, item_name, category, price, image_path " +
        "FROM menu WHERE restaurant_id=? AND item_name LIKE ?";

    @Override
    public List<Menu> findByRestaurant(int restaurantId) {
        List<Menu> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(FIND_BY_RESTAURANT)) {

            ps.setInt(1, restaurantId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Menu m = new Menu();
                    m.setId(rs.getInt("id"));
                    m.setRestaurantId(rs.getInt("restaurant_id"));
                    m.setItemName(rs.getString("item_name"));
                    m.setCategory(rs.getString("category"));
                    m.setPrice(rs.getDouble("price"));
                    m.setImagePath(rs.getString("image_path"));
                    list.add(m);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public Menu findById(int id) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(FIND_BY_ID)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Menu m = new Menu();
                    m.setId(rs.getInt("id"));
                    m.setRestaurantId(rs.getInt("restaurant_id"));
                    m.setItemName(rs.getString("item_name"));
                    m.setCategory(rs.getString("category"));
                    m.setPrice(rs.getDouble("price"));
                    m.setImagePath(rs.getString("image_path"));
                    return m;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Menu> searchByName(String keyword) {
        List<Menu> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SEARCH_ALL)) {

            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Menu m = new Menu();
                    m.setId(rs.getInt("id"));
                    m.setRestaurantId(rs.getInt("restaurant_id"));
                    m.setItemName(rs.getString("item_name"));
                    m.setCategory(rs.getString("category"));
                    m.setPrice(rs.getDouble("price"));
                    m.setImagePath(rs.getString("image_path"));
                    list.add(m);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Menu> searchByNameAndRestaurant(String keyword, int restaurantId) {
        List<Menu> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SEARCH_BY_REST)) {

            ps.setInt(1, restaurantId);
            ps.setString(2, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Menu m = new Menu();
                    m.setId(rs.getInt("id"));
                    m.setRestaurantId(rs.getInt("restaurant_id"));
                    m.setItemName(rs.getString("item_name"));
                    m.setCategory(rs.getString("category"));
                    m.setPrice(rs.getDouble("price"));
                    m.setImagePath(rs.getString("image_path"));
                    list.add(m);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
