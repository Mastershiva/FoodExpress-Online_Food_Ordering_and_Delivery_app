package com.DAO;

import java.util.List;
import com.model.Restaurant;

public interface RestaurantDAO {
    List<Restaurant> findAll();
    Restaurant findById(int id);
}
