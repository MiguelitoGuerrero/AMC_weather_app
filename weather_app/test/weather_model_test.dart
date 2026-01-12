import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Test', () {
    test('Should parse Manila OpenWeatherMap JSON correctly', () {
      // 1. Arrange: Realistic Manila JSON structure from OpenWeatherMap
      final Map<String, dynamic> manilaJson = {
        "weather": [
          {"main": "Clouds"}
        ],
        "main": {
          "temp": 31.52,
          "humidity": 62,
        },
        "wind": {"speed": 4.12},
        "name": "Manila"
      };

      // 2. Act
      final weather = Weather.fromJson(manilaJson);

      // 3. Assert
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.52);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 62);
      expect(weather.windSpeed, 4.12);
    });
  });
}
