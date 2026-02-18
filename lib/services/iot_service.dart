import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class IoTService {
  // Get current location
  static Future<Map<String, double>?> getCurrentLocation() async {
    try {
      // Check if running on web
      if (kIsWeb) {
        print("Location not available on web");
        return null;
      }

      // Check permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return null;
        }
      }

      // Get position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      return {
        'latitude': position.latitude,
        'longitude': position.longitude,
      };
    } catch (e) {
      print("Error getting location: $e");
      return null;
    }
  }

  // Send emergency alert to ESP32
  static Future<bool> sendAlertToESP32({
    required String esp32Ip,
    required Map<String, double>? location,
  }) async {
    try {
      final url = Uri.parse("http://$esp32Ip/alert");
      
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'type': 'emergency',
          'timestamp': DateTime.now().toIso8601String(),
          'location': location,
          'message': '🚨 EMERGENCY ALERT FROM APP!',
        }),
      ).timeout(const Duration(seconds: 5));

      return response.statusCode == 200;
    } catch (e) {
      print("Error sending to ESP32: $e");
      return false;
    }
  }

  // Send alert via Telegram (if ESP32 has internet)
  static Future<bool> sendTelegramAlert({
    required String botToken,
    required String chatId,
    required Map<String, double>? location,
  }) async {
    try {
      final url = Uri.parse("https://api.telegram.org/bot$botToken/sendMessage");
      
      String locationText = "📍 Location: Not available";
      String mapsLink = "";
      
      if (location != null) {
        locationText = "📍 Location: ${location['latitude']}, ${location['longitude']}";
        mapsLink = "https://www.google.com/maps?q=${location['latitude']},${location['longitude']}";
      }

      String message = '''
🚨 <b>EMERGENCY ALERT FROM SAFE LINK!</b> 🚨

⏰ Time: ${DateTime.now().toString()}
$locationText
🔗 Maps Link: $mapsLink

⚠️ User has triggered emergency alert!
Please respond immediately!
''';

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'chat_id': chatId,
          'text': message,
          'parse_mode': 'HTML',
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      print("Error sending Telegram alert: $e");
      return false;
    }
  }

  // Check ESP32 connection status
  static Future<bool> checkESP32Connection(String esp32Ip) async {
    try {
      final url = Uri.parse("http://$esp32Ip/status");
      final response = await http.get(url).timeout(const Duration(seconds: 3));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}