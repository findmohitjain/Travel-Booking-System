package com.simplilearn.travel.controller;

import com.simplilearn.travel.entity.Booking;
import com.simplilearn.travel.entity.User;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

@Controller
@RequestMapping("/booking")
public class UserController {

	@GetMapping("/login")
	public String loginPage() {
		return "login";
	}

	@PostMapping("/login")
	public String loginUser(User user, HttpSession session) {

	    try {
	        RestTemplate restTemplate = new RestTemplate();
	        String USER_API_URL = "http://localhost:8080/bookingApi/login";

	        User loggedInUser = restTemplate.postForObject(USER_API_URL, user, User.class);

	        if (loggedInUser != null) {

	            session.setAttribute("user", loggedInUser);
	            session.setAttribute("userId", loggedInUser.getId());
	            session.setAttribute("username", loggedInUser.getUsername());
	            session.setAttribute("name", loggedInUser.getName());

	           
	            if ("admin".equalsIgnoreCase(loggedInUser.getUsertype())) {
	                return "redirect:http://localhost:8080/booking/admin";
	            } else if ("user".equalsIgnoreCase(loggedInUser.getUsertype())) {
	                return "redirect:http://localhost:8080/booking/home";
	            } else {
	                return "redirect:http://localhost:8080/booking/login";
	            }
	        } else {
	            return "redirect:http://localhost:8080/booking/login";
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	        return "redirect:http://localhost:8080/booking/login";
	    }
	}


	@GetMapping("/register")
	public String registerPage() {
		return "register";
	}

	@PostMapping("/register")
	public String registerUser(@ModelAttribute User user) {

		try {
			RestTemplate restTemplate = new RestTemplate();
			String USER_API_URL = "http://localhost:8080/bookingApi/register";

			restTemplate.postForObject(USER_API_URL, user, User.class);

			return "redirect:http://localhost:8080/booking/login";

		} catch (Exception e) {
			e.printStackTrace();
			return "redirect:http://localhost:8080/booking/register";
		}
	}

	@PostMapping("/book")
	public String bookRide(@ModelAttribute Booking booking, HttpSession session) {

		User user = (User) session.getAttribute("user");
		if (user == null)
			return "redirect:http://localhost:8080/booking/login";
        
		booking.setUserId(user.getId());
		booking.setUsername(user.getUsername());
		booking.setStatus("BOOKED");
		booking.setBookingdate(LocalDate.now());

		RestTemplate restTemplate = new RestTemplate();
		restTemplate.postForObject("http://localhost:8080/bookingApi/booking", booking, Booking.class);

		return "redirect:http://localhost:8080/booking/home";
	}

	@GetMapping("/home")
	public String homePage(HttpSession session, HttpServletRequest request) {
		
		User user = (User) session.getAttribute("user");
		if (user == null || !"user".equalsIgnoreCase(user.getUsertype())) {
			return "redirect:http://localhost:8080/booking/login";
		}

		try {
			RestTemplate restTemplate = new RestTemplate();
			String USER_API_URL = "http://localhost:8080/bookingApi/getBookingsByUserId/"+user.getId(); // REST API for all users

			// Get all users
			Booking[] usersArray = restTemplate.getForObject(USER_API_URL, Booking[].class);
			List<Booking> bookings = usersArray != null ? Arrays.asList(usersArray) : new ArrayList<>();

			request.setAttribute("bookings", bookings);

		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("bookings", new ArrayList<>());
		}

//		return "redirect:http://localhost:8080/booking/admin"; // admin.jsp
		return "home";
	}

	@GetMapping("/admin")
	public String adminPage(HttpSession session, HttpServletRequest request) {
		// Check if admin is logged in
		User admin = (User) session.getAttribute("user");
		if (admin == null || !"admin".equalsIgnoreCase(admin.getUsertype())) {
			return "redirect:http://localhost:8080/booking/login";
		}

		try {
			RestTemplate restTemplate = new RestTemplate();
			String USER_API_URL = "http://localhost:8080/bookingApi/getAllUsers"; // REST API for all users

			// Get all users
			User[] usersArray = restTemplate.getForObject(USER_API_URL, User[].class);
			List<User> users = usersArray != null ? Arrays.asList(usersArray) : new ArrayList<>();

			request.setAttribute("users", users);

		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("users", new ArrayList<>());
		}

		return "admin"; // admin.jsp
	}

	@PostMapping("/updateUser")
	public String updateUser(@ModelAttribute User user, HttpSession session) {

	    RestTemplate restTemplate = new RestTemplate();
	    restTemplate.put("http://localhost:8080/bookingApi/editUser", user);

	    User loggedUser = (User) session.getAttribute("user");

	    if ("ADMIN".equalsIgnoreCase(loggedUser.getUsertype())) {
	        return "redirect:http://localhost:8080/booking/admin";
	    } else {
	        return "redirect:http://localhost:8080/booking/home";
	    }
	}

	@PostMapping("/registerAdmin")
	public String registerAdminUser(@ModelAttribute User user) {

		try {
			RestTemplate restTemplate = new RestTemplate();
			String USER_API_URL = "http://localhost:8080/bookingApi/register";

			restTemplate.postForObject(USER_API_URL, user, User.class);

			return "redirect:http://localhost:8080/booking/admin";

		} catch (Exception e) {
			e.printStackTrace();
			return "redirect:http://localhost:8080/booking/login";
		}
	}

	@PostMapping("/updateBooking")
	public String updateBooking(@ModelAttribute Booking booking, HttpSession session) {

	    User loggedUser = (User) session.getAttribute("user");
	    if (loggedUser == null) {
	        return "redirect:http://localhost:8080/booking/login";
	    }

	    RestTemplate restTemplate = new RestTemplate();

	    restTemplate.put(
	        "http://localhost:8080/bookingApi/updateBooking/" + booking.getBookingId(),
	        booking
	    );

	    if ("ADMIN".equalsIgnoreCase(loggedUser.getUsertype())) {
	        return "redirect:http://localhost:8080/booking/admin";
	    } else {
	        return "redirect:http://localhost:8080/booking/home";
	    }
	}

	
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:http://localhost:8080/booking/login";
	}

}
