package com.simplilearn.travel.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DistancePageController {
	@GetMapping("/find-distance")  // URL to access in browser
    public String findDistancePage() {
        return "findDistance";       // matches findDistance.jsp
    }
}
