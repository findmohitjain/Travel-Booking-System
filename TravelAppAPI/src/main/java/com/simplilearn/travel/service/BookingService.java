package com.simplilearn.travel.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.simplilearn.travel.entity.Booking;
import com.simplilearn.travel.entity.User;
import com.simplilearn.travel.repository.BookingRepo;

@Service
public class BookingService {

	@Autowired
	BookingRepo repo;
	
	public Booking insertIntoBooking(Booking booking) {
		
		return repo.save(booking);
	}
	
	public List<Booking> getAllDbBooking() {
        return repo.findAll();
    }
	
	
	public List<Booking> getAllDbBookingById(Long userId) {
	    return repo.findByUserId(userId);
	}

	public Optional<Booking> findById(int id) {
	    return repo.findById(id);
	}

	public Booking updateBooking(Booking booking) {
	    return repo.save(booking);
	}



}
