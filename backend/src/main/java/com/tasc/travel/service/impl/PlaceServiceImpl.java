package com.tasc.travel.service.impl;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Default implementation of {@link PlaceService}.
 */
@Service
public class PlaceServiceImpl implements PlaceService {

    private final PlaceRepository placeRepository;

    public PlaceServiceImpl(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Place> getAllPlace() {
        return placeRepository.findAll(Sort.by(Sort.Direction.ASC, "id"));
    }
}

