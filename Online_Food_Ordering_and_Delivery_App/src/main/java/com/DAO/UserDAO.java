package com.DAO;

import com.model.User;

public interface UserDAO {
	boolean save(User user);
	User findByEmailAndPassword(String email, String password);
	void updateMobile(int userId, String mobile);

}
