package com.DAOImpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.DAO.AddressDAO;
import com.model.Address;
import com.util.DBConnection;

public class AddressDAOImpl implements AddressDAO {

    private static final String FIND_BY_USER =
        "SELECT id, user_id, label, line1, line2, city, state, pincode, is_default " +
        "FROM user_address WHERE user_id=?";

    private static final String INSERT =
        "INSERT INTO user_address(user_id, label, line1, line2, city, state, pincode, is_default) " +
        "VALUES(?,?,?,?,?,?,?,?)";

    private static final String CLEAR_DEFAULT =
        "UPDATE user_address SET is_default=0 WHERE user_id=?";

    private static final String SET_DEFAULT =
        "UPDATE user_address SET is_default=1 WHERE user_id=? AND id=?";

    private static final String FIND_BY_ID =
        "SELECT id, user_id, label, line1, line2, city, state, pincode, is_default " +
        "FROM user_address WHERE id=?";

    @Override
    public List<Address> findByUser(int userId) {
        List<Address> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(FIND_BY_USER)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Address a = new Address();
                    a.setId(rs.getInt("id"));
                    a.setUserId(rs.getInt("user_id"));
                    a.setLabel(rs.getString("label"));
                    a.setLine1(rs.getString("line1"));
                    a.setLine2(rs.getString("line2"));
                    a.setCity(rs.getString("city"));
                    a.setState(rs.getString("state"));
                    a.setPincode(rs.getString("pincode"));
                    a.setDefaultAddress(rs.getInt("is_default") == 1);
                    list.add(a);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public void save(Address address) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT)) {

            ps.setInt(1, address.getUserId());
            ps.setString(2, address.getLabel());
            ps.setString(3, address.getLine1());
            ps.setString(4, address.getLine2());
            ps.setString(5, address.getCity());
            ps.setString(6, address.getState());
            ps.setString(7, address.getPincode());
            ps.setInt(8, address.isDefaultAddress() ? 1 : 0);
            ps.executeUpdate();

        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public void setDefault(int userId, int addressId) {
        try (Connection con = DBConnection.getConnection()) {
            try (PreparedStatement ps1 = con.prepareStatement(CLEAR_DEFAULT)) {
                ps1.setInt(1, userId);
                ps1.executeUpdate();
            }
            try (PreparedStatement ps2 = con.prepareStatement(SET_DEFAULT)) {
                ps2.setInt(1, userId);
                ps2.setInt(2, addressId);
                ps2.executeUpdate();
            }
        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public Address findById(int id) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(FIND_BY_ID)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Address a = new Address();
                    a.setId(rs.getInt("id"));
                    a.setUserId(rs.getInt("user_id"));
                    a.setLabel(rs.getString("label"));
                    a.setLine1(rs.getString("line1"));
                    a.setLine2(rs.getString("line2"));
                    a.setCity(rs.getString("city"));
                    a.setState(rs.getString("state"));
                    a.setPincode(rs.getString("pincode"));
                    a.setDefaultAddress(rs.getInt("is_default") == 1);
                    return a;
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
}
