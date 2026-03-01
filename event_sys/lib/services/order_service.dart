import 'dart:convert';
import 'dart:developer';

import 'package:event_sys/models/order.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class OrderService {

  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/order';
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<void> createOrder(String token, int eventId, int cardId, List<Map<String, dynamic>> tickets) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/create'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'eventId': eventId,
          'cardId': cardId,
          'tickets': tickets.map((ticket) => {
            'ticketTypeId': ticket['ticketId'],
            'quantity': ticket['quantity'],
            'subtotal': ticket['quantity'] * ticket['price'],
          }).toList(),        
          }),
      );

      if (response.statusCode == 200) {
        log("Order created successfully");
      } else {
        log("Error creating order: ${response.statusCode}");
      }
    } catch (e) {
      log("an unexpected error occures");
      
    }
  }

  Future<List<Order>> getMyOrders(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/allOrders'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Order.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load cards');
    }
  }
}