package com.simplilearn.travel.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.simplilearn.travel.entity.BookingFare;
import com.simplilearn.travel.service.BookingFareService;

@RestController
@RequestMapping("/bookingApi/fare")
public class BookingFareController {

	@Autowired
	BookingFareService service;
	
	 @PostMapping("/set")
	 public String setFare(@RequestBody BookingFare fare) {
	        service.insertOrUpdateBookingFare(fare.getFare());
	        return "Fare updated successfully";
	    }

	    @GetMapping("/get")
	    public double getFare() {
	        return service.getCurrentFare();
	    }
	
}
