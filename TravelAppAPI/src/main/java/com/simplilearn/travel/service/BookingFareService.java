package com.simplilearn.travel.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.simplilearn.travel.entity.BookingFare;
import com.simplilearn.travel.repository.BookingFareRepo;


@Service
public class BookingFareService {

    @Autowired
    private BookingFareRepo repo;

    private static final int FIXED_ID = 1;

    public BookingFare insertOrUpdateBookingFare(double fareValue) {

        BookingFare bookingFair =
                repo.findById(FIXED_ID).orElse(new BookingFare());

        bookingFair.setId(FIXED_ID);     
        bookingFair.setFare(fareValue); 

        return repo.save(bookingFair); 
    }

    public double getCurrentFare() {
        return repo.findById(FIXED_ID)
                   .map(BookingFare::getFare)
                   .orElse(0.0);
    }
}
