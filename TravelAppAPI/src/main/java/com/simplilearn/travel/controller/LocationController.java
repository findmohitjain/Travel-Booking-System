package com.simplilearn.travel.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.simplilearn.travel.service.DistanceService;

@RestController
@RequestMapping("bookingApi/api/location")
public class LocationController {
    @Autowired
    private DistanceService distanceService;

    @GetMapping("/distance")
    public ResponseEntity<?> getDistance(@RequestParam String from, @RequestParam String to) {
        return ResponseEntity.ok(distanceService.calculateDistance(from, to));
    }
}