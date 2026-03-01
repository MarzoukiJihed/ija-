import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class StatsService {
  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/stats'; // Update for physical devices if needed
  final FlutterSecureStorage storage = const FlutterSecureStorage();

 

 Future<Map<String, double>> getTotalRevenueByTicketTypes(String eventId) async {
  final token = await storage.read(key: 'jwt_token');
  try {
    var url = Uri.parse("$baseUrl/revenue/$eventId");
    var response = await http.get(url, headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    });

    if (response.statusCode == 200) {
      final Map<String, dynamic> rawData = json.decode(response.body);
      
      // Convertir les valeurs en double
      final converted = rawData.map((key, value) => MapEntry(key, double.tryParse(value.toString()) ?? 0.0));

      return converted;
    } else {
      return {};
    }
  } catch (e) {
    return {};
  }
}

//get all orders
Future<int> getTotalOrders(String eventId) async {
  try {
    final token = await storage.read(key: 'jwt_token');
    var url = Uri.parse("$baseUrl/orders/$eventId");
    var response = await http.get(url, headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    });
    if (response.statusCode == 200) {
      final int totalOrder = json.decode(response.body);
      return totalOrder;
    } 
    return 0;
  } catch (e) {
    return 0;
  }
}  
}