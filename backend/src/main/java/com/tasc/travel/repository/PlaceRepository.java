package com.tasc.travel.repository;

import com.tasc.travel.model.Place;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * JPA repository for managing {@link Place} records.
 */
@Repository
public interface PlaceRepository extends JpaRepository<Place, Long> {
}

