package com.simplilearn.travel.controller;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.RestTemplate;

@Controller
@RequestMapping("booking")
public class JspController {

	private final RestTemplate restTemplate = new RestTemplate();

	@PostMapping("/setFare")
	public String setFare(@RequestParam(value = "pricePerKm", defaultValue = "0") double price) {
   System.out.println(price);
		String url = "http://localhost:8080/bookingApi/fare/set";

		String json = "{ \"fare\" : " + price + " }";

		HttpHeaders headers = new HttpHeaders();
		headers.setContentType(MediaType.APPLICATION_JSON);

		HttpEntity<String> request = new HttpEntity<>(json, headers);

		restTemplate.postForObject(url, request, String.class);

		return "redirect:http://localhost:8080/booking/admin";
	}

	@GetMapping("/getFare")
    public String getFare(Model model) {

        String url = "http://localhost:8080/bookingApi/fare/get";
        Double currentFare = restTemplate.getForObject(url, Double.class);

        model.addAttribute("currentFare", currentFare);

        return "getFare"; // JSP page name
    }
}
