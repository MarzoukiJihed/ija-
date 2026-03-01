import 'package:event_sys/models/purchased_ticket_response.dart';

class Order {
  final int id;
  final int eventId;
  final int cardId;
  final List<PurchasedTicketResponse> tickets;

  Order({
    required this.id,
    required this.eventId,
    required this.cardId,
    required this.tickets,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['orderId'] as int? ?? 0, // Provide default if null
      eventId: json['eventId'] as int? ?? 0,
      cardId: json['cardId'] as int? ?? 0,
      tickets: (json['tickets'] as List<dynamic>?)
              ?.map((ticketJson) => PurchasedTicketResponse.fromJson(
                  ticketJson as Map<String, dynamic>))
              .toList() ??
          [], // Empty list if null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': id,
      'eventId': eventId,
      'cardId': cardId,
      'tickets': tickets.map((ticket) => ticket.toJson()).toList(),
    };
  }
}