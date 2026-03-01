import 'dart:convert';
import 'package:event_sys/utils/constants/api_constants.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/auth'; // Update for physical devices if needed
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<String> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/authenticate'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
        {
          'email': email, 
          'password': password
        }
      ),
    );


    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      String token = data['token']; // Adjust based on your API response
      await storage.write(key: 'jwt_token', value: token);
      return token;
    } else {
      return response.body;
    }
  }

  Future<int> register(String firstName, String lastName, String email, String password, String confirmPassword) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'firstName': firstName.capitalizeFirst!.trim(),
        'lastName': lastName.capitalizeFirst!.trim(),
        'email': email.trim(), 
        'password': password.trim(),
        'confirmPassword': confirmPassword.trim(),
      }),
    );
    return response.statusCode; // Adjust based on your API response
  }

  Future<bool> activateAccount(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/activate-account?token=$token'),
    );
    return response.statusCode == 200;
  }

  Future<void> logout() async {
    await storage.delete(key: 'jwt_token');
  }

  Future<String?> getToken() async {
    return await storage.read(key: 'jwt_token');
  }
}


