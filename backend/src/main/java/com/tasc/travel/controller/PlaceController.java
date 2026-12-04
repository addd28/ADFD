package com.tasc.travel.controller;

import com.tasc.travel.model.Place;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST controller exposing travel destination endpoints for the mobile application.
 */
@RestController
@RequestMapping("/api/places")
@CrossOrigin(origins = "*")
public class PlaceController {

    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    /**
     * Returns all travel destinations for the home page.
     *
     * @return HTTP 200 with JSON list of places
     */
    @GetMapping("/getAllPlace")
    public ResponseEntity<List<Place>> getAllPlace() {
        List<Place> places = placeService.getAllPlace();
        return ResponseEntity.ok(places);
    }
}

