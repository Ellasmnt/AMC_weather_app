import 'package:flutter_test/flutter_test.dart';
import 'package:samon/models/weather.dart';
// Note: Ensure this matches the package name in your pubspec.yaml


void main() {
  group('Weather Model Tests', () {
    test('should create a valid Weather instance from Manila OpenWeatherMap JSON', () {
      // 1. Arrange: A realistic JSON response for Manila from OpenWeatherMap
      final Map<String, dynamic> jsonResponse = {
        "coord": {"lon": 120.9822, "lat": 14.5995},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "main": {
          "temp": 31.5,
          "feels_like": 35.2,
          "temp_min": 30.0,
          "temp_max": 33.0,
          "pressure": 1008,
          "humidity": 62
        },
        "wind": {"speed": 4.12, "deg": 80},
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final weather = Weather.fromJson(jsonResponse);

      // 3. Assert: Verify every field used in WeatherScreen matches the JSON
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.5);
      expect(weather.mainCondition, 'Clouds');
      expect(weather.description, 'broken clouds');
      expect(weather.humidity, 62);
      expect(weather.windSpeed, 4.12);
    });

    test('should handle numeric values correctly when they arrive as integers', () {
      // OpenWeatherMap often sends 30 instead of 30.0
      final Map<String, dynamic> jsonWithInts = {
        "name": "Manila",
        "main": {
          "temp": 30, // Integer
          "humidity": 60
        },
        "weather": [
          {"main": "Clear", "description": "clear sky"}
        ],
        "wind": {
          "speed": 5 // Integer
        }
      };

      final weather = Weather.fromJson(jsonWithInts);

      // Assert that the model converted ints to doubles safely
      expect(weather.temperature, 30.0);
      expect(weather.windSpeed, 5.0);
    });
  });
}
