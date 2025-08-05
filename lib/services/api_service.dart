import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/vehicle.dart';

class ApiService {
  static const String baseUrl =
      'https://voiwebapp-swen-661-2a69f04e0cd6.herokuapp.com/api';

  static const Map<String, String> headers = {
    'Accept': '*/*',
    'Accept-Language': 'en-US,en;q=0.9',
    'Cache-Control': 'no-cache',
    'Connection': 'keep-alive',
    'Pragma': 'no-cache',
    'Sec-Fetch-Dest': 'empty',
    'Sec-Fetch-Mode': 'cors',
    'Sec-Fetch-Site': 'same-origin',
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36',
    'sec-ch-ua':
        '"Not)A;Brand";v="8", "Chromium";v="138", "Google Chrome";v="138"',
    'sec-ch-ua-mobile': '?0',
    'sec-ch-ua-platform': '"macOS"',
  };

  // Get all vehicles
  static Future<List<Vehicle>> getVehicles() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/vehicles'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Vehicle.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load vehicles: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load vehicles: $e');
    }
  }

  // Get vehicle makes
  static Future<List<String>> getMakes() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/vehicles/makes'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<String>();
      } else {
        throw Exception('Failed to load makes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load makes: $e');
    }
  }

  // Get vehicle reasons
  static Future<List<String>> getReasons() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/vehicles/reasons'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<String>();
      } else {
        throw Exception('Failed to load reasons: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load reasons: $e');
    }
  }

  // Get vehicle years
  static Future<List<String>> getYears() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/vehicles/years'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<String>();
      } else {
        throw Exception('Failed to load years: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load years: $e');
    }
  }

  // Simple login validation (hardcoded as requested)
  static Future<bool> login(String username, String password) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Hardcoded credentials as requested
    return username == 'test' && password == 'password';
  }
}
