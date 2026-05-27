import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class LoginProvider with ChangeNotifier {
  Future<Position> getLocationFromAPIProvide() async {
    final response = await http.get(Uri.parse('http://ip-api.com/json'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      

      Position position = Position(
        longitude: data['lat'],
        latitude: data['lon'],
        timestamp: DateTime.now(),
        accuracy: 10.0,
        altitude: 5.0,
        heading: 0.0,
        speed: 0.0,
        speedAccuracy: 1.0,
        headingAccuracy: 1.0, // optional (null if not needed)
        altitudeAccuracy: 1.0, // optional (null if not needed)
      );
      return position;
      // print('Country: ${data['country']}');
      // print('City: ${data['city']}');
      // print('Latitude: ${data['lat']}');
      // print('Longitude: ${data['lon']}');
    } else {
      throw Exception('Failed to load location');
    }
  }
}
