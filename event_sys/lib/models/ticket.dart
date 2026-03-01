class Ticket {

  final int id;
  final String type;
  final int quantity;
  final double price;

  Ticket({
    required this.id,
    required this.type,
    required this.quantity,
    required this.price,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['ticketId'],
      type: json['seatType'],
      quantity: json['quantity'],
      price: json['price'],
    );
  }

}