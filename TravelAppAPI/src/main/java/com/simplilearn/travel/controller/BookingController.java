package com.simplilearn.travel.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.simplilearn.travel.entity.Booking;
import com.simplilearn.travel.service.BookingService;


@RestController
@RequestMapping("bookingApi")
public class BookingController {

	@Autowired
	
	BookingService service;
	@PostMapping("/booking")
	public Booking insertBooking(@RequestBody Booking booking) {
		return  service.insertIntoBooking(booking);
	}
	
	@GetMapping("/getAllBookings")
    public List<Booking> getAllBookings() {
        return service.getAllDbBooking();
    }
	
	@GetMapping("/getBookingsByUserId/{userId}")
	@ResponseBody
	public List<Booking> getAllBookingsByUserId(@PathVariable Long userId) {
	    return service.getAllDbBookingById(userId);
	}

	@PutMapping("/updateBooking/{id}")
	public ResponseEntity<Booking> updateBooking(
	        @PathVariable int id,
	        @RequestBody Booking booking) {

	    Optional<Booking> existing = service.findById(id);

	    if (existing.isEmpty()) {
	        return ResponseEntity.notFound().build();
	    }

	    Booking b = existing.get();

	    // update allowed fields only
	    b.setStatus(booking.getStatus());

	    Booking updated = service.updateBooking(b);
	    return ResponseEntity.ok(updated);
	}

}
