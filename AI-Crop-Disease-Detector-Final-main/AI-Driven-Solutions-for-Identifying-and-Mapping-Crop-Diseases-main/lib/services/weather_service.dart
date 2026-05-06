import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';

class WeatherData {
  final double temperature;
  final String condition;
  final int humidity;
  final double rainfall;
  final String icon;
  final String locationName;

  WeatherData({
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.rainfall,
    required this.icon,
    required this.locationName,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      temperature: (json['main']['temp'] as num).toDouble(), // using metric
      condition: json['weather'][0]['main'],
      humidity: json['main']['humidity'],
      rainfall: (json['rain']?['1h'] ?? 0).toDouble(),
      icon: json['weather'][0]['icon'],
      locationName: json['name'],
    );
  }
}

class WeatherService {
  static const String _apiKey = '88ed9b1173595b6ab7ace00388d2b275';
  static const String _baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  /// MAIN METHOD (this is what your app should call)
  Future<WeatherData?> getCurrentWeather() async {
    try {
      final position = await _getCurrentPosition();

      // 🔥 Try real API first
      WeatherData? realWeather =
          await _fetchFromApi(position.latitude, position.longitude);

      if (realWeather != null) {
        return realWeather;
      }

      // 🔁 Fallback to smart weather
      return _generateSmartWeather(position);
    } catch (e) {
      print('Error: $e');

      // 🆘 Final fallback
      return _basicFallback();
    }
  }

  /// 🌐 REAL API CALL
  Future<WeatherData?> _fetchFromApi(double lat, double lon) async {
    try {
      final url = Uri.parse(
        '$_baseUrl?lat=$lat&lon=$lon&appid=$_apiKey&units=metric',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return WeatherData.fromJson(data);
      } else {
        print('API failed: ${response.body}');
        return null;
      }
    } catch (e) {
      print('API error: $e');
      return null;
    }
  }

  /// 📍 LOCATION HANDLING
  Future<Position> _getCurrentPosition() async {
    bool enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) throw Exception('Location disabled');

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Permission denied forever');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  /// 🤖 SMART FALLBACK (simplified version of yours)
  Future<WeatherData> _generateSmartWeather(Position pos) async {
    final now = DateTime.now();

    double temp = 26 + sin(now.hour / 24 * pi * 2) * 4;
    int humidity = 60 + (now.hour % 20);
    String condition = _pickCondition(now.month);

    return WeatherData(
      temperature: temp,
      condition: condition,
      humidity: humidity,
      rainfall: condition.contains('Rain') ? 3.0 : 0.0,
      icon: '02d',
      locationName: 'Estimated Location',
    );
  }

  String _pickCondition(int month) {
    if (month >= 3 && month <= 5) return 'Rainy';
    if (month >= 6 && month <= 9) return 'Sunny';
    if (month >= 10 && month <= 12) return 'Light Rain';
    return 'Partly Cloudy';
  }

  /// 🆘 FINAL FALLBACK
  Future<WeatherData> _basicFallback() async {
    return WeatherData(
      temperature: 25,
      condition: 'Unavailable',
      humidity: 50,
      rainfall: 0,
      icon: '01d',
      locationName: 'Unknown',
    );
  }

  /// 🌤 ICON URL
  static String getIconUrl(String icon) {
    return 'https://openweathermap.org/img/wn/$icon@2x.png';
  }
}