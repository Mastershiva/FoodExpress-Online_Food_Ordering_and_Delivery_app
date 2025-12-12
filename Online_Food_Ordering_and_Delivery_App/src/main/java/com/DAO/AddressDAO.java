package com.DAO;

import java.util.List;
import com.model.Address;

public interface AddressDAO {
    List<Address> findByUser(int userId);
    void save(Address address);
    void setDefault(int userId, int addressId);
    Address findById(int id);
}
