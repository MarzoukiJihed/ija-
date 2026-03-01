import 'dart:ui';

import 'package:event_sys/services/stats_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../utils/helpers/helper_functions.dart';

class StatsController extends GetxController {
  final RxMap<String, double> totalRevenueByTicketTypes = RxMap<String, double>();
  final StatsService statsService = StatsService();
  final FlutterSecureStorage storage = const FlutterSecureStorage();


  final RxInt totalOrders = RxInt(0);
  final RxMap<String, Color> ticketTypeColors = <String, Color>{}.obs;  
  
  Color getColorForTicketType(String type) {
    return ticketTypeColors.putIfAbsent(type, () => EHelperFunctions.getRandomColor(type));
  }

  Future<void> getTotalRevenueByTicketTypes(String eventId) async {
  try {
    final revenue = await statsService.getTotalRevenueByTicketTypes(eventId);
    totalRevenueByTicketTypes.value = revenue;

    // Force color init here so it reflects in the legend right away
    for (var type in revenue.keys) {
      getColorForTicketType(type);
    }
  } catch (e) {
    totalRevenueByTicketTypes.value = {};
  }
}


  Future<void> getTotalOrders(String eventId) async {
    try {
      final result = await statsService.getTotalOrders(eventId);
      totalOrders.value = result;
    } catch (e) {
      totalOrders.value = 0;
    }
  }
  
  }