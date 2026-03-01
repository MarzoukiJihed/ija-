class PurchasedTicketResponse {
  final int id;
  final String seatType;
  final int quantity;
  final double subtotal;

  PurchasedTicketResponse({
    required this.id,
    required this.seatType,
    required this.quantity,
    required this.subtotal,
  });

  factory PurchasedTicketResponse.fromJson(Map<String, dynamic> json) {
    return PurchasedTicketResponse(
      id: json['id'] as int,
      seatType: json['seatType'] ?? json['ticketTypeSeatType'], // Handle both
      quantity: json['quantity'],
      subtotal: json['subtotal'] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'seatType': seatType,
      'quantity': quantity,
      'subtotal': subtotal,
    };
  }
}