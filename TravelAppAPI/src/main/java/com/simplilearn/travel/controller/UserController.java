package com.simplilearn.travel.controller;


import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.simplilearn.travel.entity.User;
import com.simplilearn.travel.service.UserService;

@RestController
@RequestMapping("bookingApi")
public class UserController {

	@Autowired
	UserService service;
	@ResponseBody
	@PostMapping("register")
	public User insert(@RequestBody User user) {
		user.setCreationdate(LocalDate.now());
		user.setUsertype("USER");
		
		return service.insertUserIntoDb(user);
	}
	
	@PostMapping("/login")
	public ResponseEntity<User> login(@RequestBody User user) {

	    User dbUser = service.getUserFromDb(user);

	    if (dbUser != null) {
	        return ResponseEntity.ok(dbUser);   
	    } else {
	        return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
	    }
	}

	@GetMapping("/getAllUsers")
    public List<User> getAllUsers() {
        return service.findAllUserDb();
    }
	
	@GetMapping("/getUserById/{id}")
	@ResponseBody
	public List<User> getAllUserById(@PathVariable int id) {
	    return service.getAllDbUserById(id);
	}
	
//	@GetMapping("getUserById/{id}")
//	public User getUserById(@PathVariable  int id){
//		
//		return service.findUserById(id);
//	}
	
	@PutMapping("/editUser")
	public User editUser(@RequestBody User user) {
	    return service.editUser(user);
	}

	@DeleteMapping("/deleteUsers/{id}")
	public ResponseEntity<String> deleteUser(@PathVariable int id) {

	    boolean deleted = service.deleteUserById(id);

	    if (deleted) {
	        return ResponseEntity.ok("User deleted successfully");
	    } else {
	        return ResponseEntity.status(HttpStatus.NOT_FOUND)
	                .body("User not found");
	    }
	}
	
}
