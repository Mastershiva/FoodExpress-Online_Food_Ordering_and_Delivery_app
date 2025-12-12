package com.DAO;

import java.util.List;
import com.model.Menu;

public interface MenuDAO {
    List<Menu> findByRestaurant(int restaurantId);
    Menu findById(int id);
    List<Menu> searchByName(String keyword);
    List<Menu> searchByNameAndRestaurant(String keyword, int restaurantId);

}
