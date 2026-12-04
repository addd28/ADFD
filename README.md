# TASC Travel Application (Flutter + Spring Boot)

Mobile travel application built for the **Introduction to Dart Programming** practical exam using **Flutter** (frontend) and **Spring Boot** (backend).

## Project Structure

```text
ADFD/
├── backend/                     # Spring Boot 3.5 REST API (Java 21 + H2)
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/tasc/travel/
│       │   ├── TravelApiApplication.java
│       │   ├── config/          # CORS configuration & H2 data seeding
│       │   ├── controller/      # PlaceController (/api/places/getAllPlace)
│       │   ├── model/           # Place JPA entity
│       │   ├── repository/      # PlaceRepository
│       │   └── service/         # PlaceService & PlaceServiceImpl
│       └── resources/
│           ├── application.properties
│           └── static/images/   # Local destination photos served by backend
└── frontend/                    # Flutter Mobile Application
    ├── pubspec.yaml
    └── lib/
        ├── main.dart
        ├── config/api_config.dart
        ├── constants/app_colors.dart
        ├── models/place.dart
        ├── services/place_service.dart
        ├── pages/home_page.dart
        └── widgets/
            ├── category_item.dart
            ├── destination_card.dart
            └── home_bottom_nav_bar.dart
```

## API Endpoint

- **GET** `http://localhost:8080/api/places/getAllPlace`
- Returns a JSON array of travel destinations (`id`, `name`, `imageUrl`, `rating`, `isFavorite`, `category`, `description`).
- Destination images are served statically from `http://localhost:8080/images/<filename>.jpg`.

## How to Run

### 1. Start Spring Boot Backend

```powershell
cd backend
mvn spring-boot:run
```

*(If `mvn` is not in `PATH`, use IntelliJ IDEA's bundled Maven or run `TravelApiApplication` directly from IntelliJ IDEA.)*

Verify the API:
```powershell
Invoke-RestMethod http://localhost:8080/api/places/getAllPlace
```

### 2. Run Flutter Frontend

```powershell
cd frontend
flutter pub get
flutter run
```

- On **Android Emulator**, `ApiConfig` automatically uses `http://10.0.2.2:8080`.
- On **Chrome / Windows / iOS Simulator**, `ApiConfig` automatically uses `http://localhost:8080`.
- To override the backend host (e.g. physical device on LAN):
  ```powershell
  flutter run --dart-define=API_BASE_URL=http://<YOUR_PC_IP>:8080
  ```

