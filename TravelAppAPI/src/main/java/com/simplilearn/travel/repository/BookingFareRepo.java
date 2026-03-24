package com.simplilearn.travel.repository;


import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.simplilearn.travel.entity.BookingFare;

@Repository
public interface BookingFareRepo extends JpaRepository<BookingFare, Integer>{

	
}
