import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/place.dart';

/// Service responsible for communicating with the Spring Boot Place API.
class PlaceService {
  PlaceService({http.Client? client, String? endpointUrl})
    : _client = client ?? http.Client(),
      _endpointUrl = endpointUrl ?? ApiConfig.getAllPlaceEndpoint;

  final http.Client _client;
  final String _endpointUrl;

  /// Calls the `getAllPlace` API and parses the JSON list into [Place] models.
  Future<List<Place>> getAllPlace() async {
    final uri = Uri.parse(_endpointUrl);
    final response = await _client
        .get(uri, headers: const <String, String>{'Accept': 'application/json'})
        .timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load places (HTTP ${response.statusCode})');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List<dynamic>) {
      throw const FormatException('Expected a JSON array from getAllPlace');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Place.fromJson)
        .toList();
  }

  void dispose() {
    _client.close();
  }
}
