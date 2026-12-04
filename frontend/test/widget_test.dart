import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasc_travel_app/pages/home_page.dart';
import 'package:tasc_travel_app/services/place_service.dart';

void main() {
  final samplePlacesJson = [
    {
      'id': 1,
      'name': 'Hoi An',
      'imageUrl': '/images/hoi_an.jpg',
      'rating': 4.0,
      'isFavorite': true,
      'category': 'Hotels',
      'description': 'Historic ancient town',
    },
    {
      'id': 2,
      'name': 'Sai Gon',
      'imageUrl': '/images/sai_gon.jpg',
      'rating': 4.5,
      'isFavorite': true,
      'category': 'Flights',
      'description': 'Dynamic city',
    },
    {
      'id': 3,
      'name': 'Da Nang',
      'imageUrl': '/images/da_nang.jpg',
      'rating': 4.7,
      'isFavorite': true,
      'category': 'Hotels',
      'description': 'Coastal bridge city',
    },
    {
      'id': 4,
      'name': 'Sapa',
      'imageUrl': '/images/sapa.jpg',
      'rating': 4.6,
      'isFavorite': true,
      'category': 'Hotels',
      'description': 'Misty mountains',
    },
    {
      'id': 5,
      'name': 'Ha Long',
      'imageUrl': '/images/ha_long.jpg',
      'rating': 4.8,
      'isFavorite': true,
      'category': 'Flights',
      'description': 'Emerald bay',
    },
    {
      'id': 6,
      'name': 'Ha Noi',
      'imageUrl': '/images/ha_noi.jpg',
      'rating': 4.4,
      'isFavorite': true,
      'category': 'Flights',
      'description': 'Capital city',
    },
  ];

  PlaceService buildMockService() {
    final mockClient = MockClient((http.Request request) async {
      expect(request.url.path, '/api/places/getAllPlace');
      return http.Response(
        jsonEncode(samplePlacesJson),
        200,
        headers: {'content-type': 'application/json'},
      );
    });
    return PlaceService(
      client: mockClient,
      endpointUrl: 'http://localhost:8080/api/places/getAllPlace',
    );
  }

  testWidgets(
    'HomePage loads places from getAllPlace, scrolls Popular Destinations, and filters by category & search',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(home: HomePage(placeService: buildMockService())),
      );

      await tester.pumpAndSettle();

      // Header, search bar, category buttons, and section title.
      expect(find.text('Hi Guy!'), findsOneWidget);
      expect(find.text('Where are you going next?'), findsOneWidget);
      expect(find.text('Hotels'), findsOneWidget);
      expect(find.text('Flights'), findsOneWidget);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Popular Destinations'), findsOneWidget);

      // Initial visible cards from getAllPlace API.
      expect(find.text('Hoi An'), findsOneWidget);
      expect(find.text('4.0'), findsOneWidget);
      expect(find.text('Sai Gon'), findsOneWidget);
      expect(find.text('4.5'), findsOneWidget);

      // Verify Popular Destinations area is scrollable and reveals bottom cards.
      await tester.drag(
        find.byKey(const Key('popular_destinations_grid')),
        const Offset(0, -400),
      );
      await tester.pumpAndSettle();

      expect(find.text('Ha Long'), findsOneWidget);
      expect(find.text('Ha Noi'), findsOneWidget);
      // Header remains anchored while Popular Destinations scrolls.
      expect(find.text('Hi Guy!'), findsOneWidget);

      // Category filtering: Flights.
      await tester.tap(find.text('Flights'));
      await tester.pumpAndSettle();

      expect(find.text('Sai Gon'), findsOneWidget);
      expect(find.text('Hoi An'), findsNothing);

      // Reset to All and test live search.
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Hoi');
      await tester.pumpAndSettle();

      expect(find.text('Hoi An'), findsOneWidget);
      expect(find.text('Sai Gon'), findsNothing);
    },
  );
}
