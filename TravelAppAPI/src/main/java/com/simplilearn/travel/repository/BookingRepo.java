package com.simplilearn.travel.repository;


import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.simplilearn.travel.entity.Booking;

@Repository
public interface BookingRepo extends JpaRepository<Booking, Integer> {
	
	List<Booking> findByUserId(Long userId);

}
