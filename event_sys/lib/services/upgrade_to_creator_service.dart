import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../utils/constants/api_constants.dart';

class UpgradeToCreatorService {
  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/creator-requests'; // Update for physical devices if needed
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<bool> send(String reason) async {
    final token = await storage.read(key: 'jwt_token');
    final response = await http.post(
      Uri.parse('$baseUrl/send'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json'
      },

      body: jsonEncode({
        'reason': reason,
      }),
    );
    return response.statusCode == 201;
  }
}