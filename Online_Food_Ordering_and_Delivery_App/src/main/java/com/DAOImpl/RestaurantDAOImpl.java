package com.DAOImpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.DAO.RestaurantDAO;
import com.model.Restaurant;
import com.util.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    private static final String FIND_ALL =
            "SELECT id, name, description, address, eta_minutes, rating, image_path FROM restaurant";

    private static final String FIND_BY_ID =
            "SELECT id, name, description, address, eta_minutes, rating, image_path FROM restaurant WHERE id=?";

    @Override
    public List<Restaurant> findAll() {
        List<Restaurant> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(FIND_ALL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Restaurant r = new Restaurant();
                r.setId(rs.getInt("id"));
                r.setName(rs.getString("name"));
                r.setDescription(rs.getString("description"));
                r.setAddress(rs.getString("address"));
                r.setEtaMinutes(rs.getInt("eta_minutes"));
                r.setRating(rs.getDouble("rating"));
                r.setImagePath(rs.getString("image_path"));
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public Restaurant findById(int id) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(FIND_BY_ID)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Restaurant r = new Restaurant();
                    r.setId(rs.getInt("id"));
                    r.setName(rs.getString("name"));
                    r.setDescription(rs.getString("description"));
                    r.setAddress(rs.getString("address"));
                    r.setEtaMinutes(rs.getInt("eta_minutes"));
                    r.setRating(rs.getDouble("rating"));
                    r.setImagePath(rs.getString("image_path"));
                    return r;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
