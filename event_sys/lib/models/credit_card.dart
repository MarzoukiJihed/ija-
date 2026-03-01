class CreditCard{
  final int? id;
  final String cardNumber;
  final String expiryDate;
  final String cvv;
  final double? balance;
  final bool? isExpired;

  const CreditCard({
    this.id,
    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
    this.balance,
    this.isExpired,
  });

  Map<String, dynamic> toJson() {
    return {
      'cardId': id,
      'cardNumber': cardNumber,
      'expirationDate': expiryDate,
      'cvv': cvv,
      'balance': balance,
      'expired': isExpired,
    };
  }

  factory CreditCard.fromJson(Map<String, dynamic> map) {
    return CreditCard(
      id: map["cardId"] as int,
      cardNumber: map['cardNumber'] as String,
      expiryDate: map['expirationDate'] as String,
      cvv: map['cvv'] as String,
      balance: map['balance'] as double,
      isExpired: map['expired'] as bool,
    );
  }
}
