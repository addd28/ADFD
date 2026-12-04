package com.tasc.travel.config;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

/**
 * Seeds initial popular destination data on application startup.
 */
@Component
public class DataInitializer implements CommandLineRunner {

    private final PlaceRepository placeRepository;

    public DataInitializer(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @Override
    public void run(String... args) {
        if (placeRepository.count() > 0) {
            return;
        }

        List<Place> initialPlaces = List.of(
                new Place(
                        "Hoi An",
                        "/images/hoi_an.jpg",
                        4.0,
                        true,
                        "Hotels",
                        "Historic ancient town famous for yellow walls, lanterns, and riverside streets."),
                new Place(
                        "Sai Gon",
                        "/images/sai_gon.jpg",
                        4.5,
                        true,
                        "Flights",
                        "Vibrant metropolis home to Notre-Dame Cathedral Basilica and lively urban culture."),
                new Place(
                        "Da Nang",
                        "/images/da_nang.jpg",
                        4.7,
                        true,
                        "Hotels",
                        "Coastal city renowned for iconic bridges, beaches, and mountain views."),
                new Place(
                        "Sapa",
                        "/images/sapa.jpg",
                        4.6,
                        true,
                        "Hotels",
                        "Mountain retreat known for misty peaks, terraced valleys, and trekking trails."),
                new Place(
                        "Ha Long",
                        "/images/ha_long.jpg",
                        4.8,
                        true,
                        "Flights",
                        "UNESCO World Heritage bay featuring emerald waters and limestone karsts."),
                new Place(
                        "Ha Noi",
                        "/images/ha_noi.jpg",
                        4.4,
                        true,
                        "Flights",
                        "Capital city blending centuries-old heritage, Hoan Kiem Lake, and vibrant street life.")
        );

        placeRepository.saveAll(initialPlaces);
    }
}

