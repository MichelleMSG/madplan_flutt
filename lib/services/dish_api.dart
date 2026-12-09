import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/dish.dart';

// Sends a request to the API and returns the generated meals.
Future<List<Dish>> fetchRandomDishes({
  required bool vegan,
  required int peopleCount,
  required int mealCount,
}) async {
  // Android emulators use 10.0.2.2 to reach the computer running the API.
  // Other platforms can use localhost.
  final host = kIsWeb || defaultTargetPlatform != TargetPlatform.android
      ? 'localhost'
      : '10.0.2.2';

  // Sends the selected options to the API as query parameters.
  final uri = Uri.http('$host:8080', '/dishes/random', {
    'vegan': vegan.toString(),
    'meals': peopleCount.toString(),
    'count': mealCount.toString(),
  });

  // Waits up to 15 seconds for the API to respond.
  final response = await http.get(uri).timeout(const Duration(seconds: 15));

  // Convert non-success HTTP responses into an app-level error for the UI.
  if (response.statusCode != 200) {
    throw ApiException(
      'Kunne ikke hente retterne (fejl ${response.statusCode}). ${response.body}',
    );
  }

  // The endpoint is expected to return a JSON array of dish objects.
  final decoded = jsonDecode(response.body);
  if (decoded is! List) {
    throw const FormatException(
      'Vi kunne ikke hente retterne lige nu, prøv venligst igen senere.',
    );
  }

  // Validate each list entry and convert it into the app's Dish model.
  return decoded.map((item) {
    if (item is! Map) {
      throw const FormatException('En ret i listen har et ugyldigt format.');
    }
    return Dish.fromJson(Map<String, dynamic>.from(item));
  }).toList();
}

// Carries a readable API failure message to the screen that made the request.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;
}
