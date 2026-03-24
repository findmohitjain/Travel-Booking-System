package com.simplilearn.travel.service;

import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.util.UriComponentsBuilder;

@Service
public class DistanceService {

    private static final String API_KEY =
            "ibbVlcxyLE2ACaiHxblPyfIsbeLtRIyWBbmtce4PCiGh7RRmZqLwHiAWm69qHgyp";

    private static final String BASE_URL =
            "https://api.distancematrix.ai/maps/api/distancematrix/json";

    public Map<String, Object> calculateDistance(String origin, String destination) {

        RestTemplate restTemplate = new RestTemplate();

        String url = UriComponentsBuilder
                .fromUriString(BASE_URL)   // ✅ CORRECT for Spring 7
                .queryParam("origins", origin)
                .queryParam("destinations", destination)
                .queryParam("key", API_KEY)
                .build()
                .toUriString();

        return restTemplate.getForObject(url, Map.class);
    }
}
