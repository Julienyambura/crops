import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;

class ApiConfig {
  /// Your Mac's LAN IP — update if your network changes.
  /// Find it with: ipconfig getifaddr en0
  static const String lanHost = '172.16.13.86';

  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8000';
    }

    if (defaultTargetPlatform == TargetPlatform.macOS) {
      return 'http://127.0.0.1:8000';
    }

    // Physical phone (Android/iOS) — must use Mac's LAN IP, same Wi-Fi required
    return 'http://$lanHost:8000';
  }

  static String get predictUrl => '$baseUrl/predict';
}
