import 'package:flutter/foundation.dart';

/// Centralized API endpoint configuration for the TASC Travel backend.
class ApiConfig {
  ApiConfig._();

  static const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// Resolves the Spring Boot base URL for the current platform.
  ///
  /// - Uses `API_BASE_URL` if provided via `--dart-define`.
  /// - Uses `http://10.0.2.2:8080` on Android (standard emulator host loopback).
  /// - Uses `http://localhost:8080` on Web, Windows, macOS, Linux, and iOS.
  static String get baseUrl {
    if (_envBaseUrl.isNotEmpty) {
      return _envBaseUrl;
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080';
    }
    return 'http://localhost:8080';
  }

  /// Endpoint for fetching all travel destinations (`getAllPlace`).
  static String get getAllPlaceEndpoint => '$baseUrl/api/places/getAllPlace';

  /// Converts a relative backend image path (e.g. `/images/hoi_an.jpg`)
  /// into a full URL using [baseUrl].
  static String resolveImageUrl(String imageUrl) {
    if (imageUrl.startsWith('http://') || imageUrl.startsWith('https://')) {
      return imageUrl;
    }
    final normalizedPath = imageUrl.startsWith('/') ? imageUrl : '/$imageUrl';
    return '$baseUrl$normalizedPath';
  }
}
