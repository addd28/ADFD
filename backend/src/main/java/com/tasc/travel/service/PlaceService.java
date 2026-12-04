package com.tasc.travel.service;

import com.tasc.travel.model.Place;
import java.util.List;

/**
 * Service contract for destination place operations.
 */
public interface PlaceService {

    /**
     * Retrieves all available travel destinations.
     *
     * @return list of all {@link Place} entities
     */
    List<Place> getAllPlace();
}

