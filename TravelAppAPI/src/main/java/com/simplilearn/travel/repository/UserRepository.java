package com.simplilearn.travel.repository;



import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;


import com.simplilearn.travel.entity.User;

public interface UserRepository extends JpaRepository<User, Integer>{

	 User findByUsernameAndPassword(String username, String password);
	 
	 List<User> findById(int id);
	 
}
