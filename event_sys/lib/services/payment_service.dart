import 'dart:convert';
import 'dart:developer';

import 'package:event_sys/models/credit_card.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class PaymentService {
  final baseUrl = "http://${ApiConstants.baseUrl}/api/v1/payment";
  final storage = const FlutterSecureStorage();

  Future<int> addNewCard(String cardNumber, DateTime? expirationDate, String cvv) async {
    final token = await storage.read(key: 'jwt_token');

    final response = await http.post(
      Uri.parse('$baseUrl/saveCard'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'cardNumber': cardNumber.replaceAll(' ', ''),
        'expirationDate': expirationDate?.toIso8601String().split('T')[0],
        'cvv': cvv,
      }),
    );

    return response.statusCode;
  }

  Future<bool> deleteCard(int cardId) async {
    final token = await storage.read(key: 'jwt_token');
    final response = await http.delete(
      Uri.parse('$baseUrl/deleteCard/$cardId'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    return response.statusCode == 200;
  }

  
  Future<List<CreditCard>> getMyCards() async {
    final token = await storage.read(key: 'jwt_token');

    final response = await http.get(
      Uri.parse('$baseUrl/getMyCards'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      log("Cards: ${jsonList.toString()}");
      return jsonList.map((json) => CreditCard.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load cards');
    }
  }

  // Future<List<CreditCard>> getActiveCards() async {
  //   final token = await storage.read(key: 'jwt_token');

  //   final response = await http.get(
  //     Uri.parse('$baseUrl/getCards/active'),
  //     headers: {
  //       'Content-Type': 'application/json',
  //       'Authorization': 'Bearer $token',
  //     },
  //   );

  //   if (response.statusCode == 200) {
  //     final List<dynamic> jsonList = jsonDecode(response.body);
  //     return jsonList.map((json) => CreditCard.fromJson(json)).toList();
  //   } else {
  //     throw Exception('Failed to load active cards');
  //   }
  // }


}