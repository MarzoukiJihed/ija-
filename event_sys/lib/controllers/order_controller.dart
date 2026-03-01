import 'dart:convert';
import 'dart:developer';

import 'package:event_sys/services/event_service.dart';
import 'package:event_sys/services/order_service.dart';
import 'package:event_sys/services/payment_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../utils/helpers/helper_functions.dart';

class OrderController extends GetxController {
  var isLoading = false.obs;
  var myOrders = <Map<String, dynamic>>[].obs;
  var localOrders = [].obs;
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  final OrderService orderService = OrderService();
  final EventService  eventService = EventService();
  final PaymentService  paymentService = PaymentService();

  Future<void> createOrder(int eventId, int cardId, List<Map<String, dynamic>> tickets) async {
    try {
      isLoading.value = true;
      final token = await storage.read(key: 'jwt_token');
      await orderService.createOrder(token!, eventId, cardId, tickets);
    } catch (e) {
      return;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getMyOrders() async {
    try {
      isLoading.value = true;
      String token = await storage.read(key: 'jwt_token') ?? '';
      var fetchedOrders = await orderService.getMyOrders(token);
      
      if (fetchedOrders.isNotEmpty) {
        List<Map<String, dynamic>> serializableOrders = [];
        
        for (var order in fetchedOrders) {
          final event = await eventService.getEventById(order.eventId, token);
          final card = (await paymentService.getMyCards())
              .firstWhere((card) => card.id == order.cardId);
          // Now you can directly use order.tickets without additional conversion
          final tickets = order.tickets.map((ticket) => ticket.toJson()).toList();
          log('Tickets: ${tickets.toString()}');
          serializableOrders.add({
            'orderId': order.id,
            'event': event?.toJson(), // Assuming Event has a toJson() method
            'card': card.toJson(),    // Assuming Card has a toJson() method
            'tickets': tickets,
          });
        }
        
        myOrders.assignAll(serializableOrders);
        await storeOrdersLocally(myOrders);
      } else {
        myOrders.clear();
        localOrders.clear();
      }
    } catch (e) {
      log('Error getting orders: $e');
    } finally {
      isLoading.value = false;
    }
    }

  // store orders in local storage
    Future<void> storeOrdersLocally(RxList<Map<String, dynamic>> orders) async {
    try {
      if (orders.isEmpty) {
        await storage.delete(key: 'local_orders');
      }
      final String ordersJson = jsonEncode(orders);
      await storage.write(key: 'local_orders', value: ordersJson);
    } catch (e) {
      log('Error storing orders locally: $e');
      EHelperFunctions.showSnackBar("Failed to store orders locally");
    }
  }
  
  Future<void> getLocalOrders() async {
    try {
      final String? ordersJson = await storage.read(key: 'local_orders');
      if (ordersJson != null) {
        localOrders.value = List<Map<String, dynamic>>.from(jsonDecode(ordersJson));
        log('Local orders id: ${localOrders.last['orderId']}');
      }
    } catch (e) {
      log('Error reading local orders: $e');
    }
  }
}