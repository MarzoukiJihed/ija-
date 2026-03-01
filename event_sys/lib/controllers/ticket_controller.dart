import 'dart:developer';

import 'package:event_sys/services/ticket_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../models/ticket.dart';

class TicketController extends GetxController{

  final FlutterSecureStorage storage = const FlutterSecureStorage();
  final TicketService ticketService = TicketService();
  RxBool isLoading = false.obs;

  //tickets fetched from an event
  final RxList<Ticket> tickets = <Ticket>[].obs;
  
  final RxList<RxMap<int, int>> ticketMap = <RxMap<int, int>>[].obs;

  final RxList<RxMap<String, dynamic>> purchasedTickets = <RxMap<String, dynamic>>[].obs;

  // final RxMap<String, double> ticketPriceMinMax = RxMap<String, double>();
  RxDouble ticketPriceMin = 0.0.obs;
  RxDouble ticketPriceMax = 0.0.obs;
  late Rx<RangeValues> selectedPriceRange = RangeValues(0.0, 0.0).obs;  

  Future<void> getTicketsByEventId(int eventId) async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    isLoading.value = true;
    var fetchedTickets = await ticketService.getTicketsByEventId(token, eventId);

    if (fetchedTickets.isNotEmpty) {
      tickets.value = fetchedTickets;
      // add ticket id as key and ticket quantity as value to eatch tiket map in the list
      ticketMap.value = fetchedTickets.map((ticket) {
        return RxMap<int, int>.from({ticket.id: ticket.quantity});
      }).toList();

      log("Fetched tickets: ${ticketMap.toString()}");
    } else {
      tickets.clear();
      log("No tickets found");
    }
    isLoading.value = false;
  }

  void incrementQuantity(int index) {
    if (tickets.isNotEmpty) {
      int ticketId = ticketMap[index].keys.first;
      int currentQty = ticketMap[index][ticketId]!;
      int availableSeats = tickets[index].quantity;
      
      if (currentQty < availableSeats) {
        ticketMap[index][ticketId] = currentQty + 1;
      }
    }
    
  }

  void decrementQuantity(int index) {
      int ticketId = ticketMap[index].keys.first;
      int currentQty = ticketMap[index][ticketId]!;
      
      if (currentQty > 1) {
        ticketMap[index][ticketId] = currentQty - 1;
      }
  }

  int purchasedQuantity(int index) {
    return tickets.isNotEmpty ? tickets[index].quantity - ticketMap[index].values.first : 0 ;
  }

  void updatePurchasedTickets() {
    purchasedTickets.clear();
      for (int i = 0; i < ticketMap.length; i++) {
        if (purchasedQuantity(i) > 0) {
          purchasedTickets.add(RxMap<String, dynamic>.from({
            'ticketId': ticketMap[i].keys.first,
            'ticketType': tickets[i].type,
            'quantity': purchasedQuantity(i),
            'price': tickets[i].price,
          }));
        }
      }
  }

  // Get the total price of the selected tickets
  double getTotalPrice() {
    double totalPrice = 0.0;
    if (ticketMap.isNotEmpty && tickets.isNotEmpty) {
      for (int i = 0; i < ticketMap.length; i++) {
        totalPrice += tickets[i].price * purchasedQuantity(i);
      }
    } 
    return totalPrice;
  }
  
}