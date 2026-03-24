package com.simplilearn.travel.service;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


import com.simplilearn.travel.entity.User;
import com.simplilearn.travel.repository.UserRepository;

@Service
public class UserService {

	@Autowired
	UserRepository repo;
	public User insertUserIntoDb(User user) {
		return repo.save(user);
	}
	
	public User getUserFromDb(User user) {
        return repo.findByUsernameAndPassword(
                user.getUsername(),
                user.getPassword()
        );
    }
	
	public List<User> findAllUserDb(){
		return repo.findAll();
	}
	
	public List<User> getAllDbUserById(int id) {
	    return repo.findById(id);
	}
	
	public User editUser(User updatedUser) {
		
	    return repo.save(updatedUser);
	}

	
	public boolean deleteUserById(int id) {
	    if (repo.existsById(id)) {
	        repo.deleteById(id);
	        return true;
	    }
	    return false;
	}

}
