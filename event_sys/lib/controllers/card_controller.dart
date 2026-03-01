

import 'package:event_sys/services/payment_service.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../models/credit_card.dart';

class CardController extends GetxController {

  var isLoading = false.obs;
  final PaymentService paymentService = PaymentService();
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  var cardType = CardType.otherBrand.obs; // Reactive card type
  var cardNumber = "".obs; // Reactive card number
  var expiryDate = "".obs; // Reactive expiry date
  var cvv = "".obs; // Reactive CVV
  var cardHolderName = "".obs; 

  RxList myCards = <CreditCard>[].obs; // Reactive list of my cards

  var showBack = false.obs; // Variable réactive pour basculer la carte

  var selectedValue = 0.obs;

  void updateSelectedValue(int value) {
    selectedValue.value = value;
  }


  void updateCardType(String cardNumber) {
    CardType detectedType = detectCardType(cardNumber);
    cardType.value = detectedType;
  }

  // Function to detect card type based on number pattern
  CardType detectCardType(String cardNumber) {
    if (cardNumber.startsWith('4')) {
      return CardType.visa;
    } else if (cardNumber.startsWith('5')) {
      return CardType.mastercard;
    } else if (cardNumber.startsWith('34') || cardNumber.startsWith('37')) {
      return CardType.americanExpress;
    } else if (cardNumber.startsWith('6')) {
      return CardType.discover;
    } else {
      return CardType.otherBrand;
    }
  }

  String detectCreditCardType(String cardNumber) {
    if (cardNumber.startsWith('4')) {
      return "Visa";
    } else if (cardNumber.startsWith('5')) {
      return "Mastercard";
    } else if (cardNumber.startsWith('34') || cardNumber.startsWith('37')) {
      return "American Express";
    } else if (cardNumber.startsWith('6')) {
      return "Discover";
    } else {
      return "Other";
    }
  }


  void toggleCard(bool value) {
    showBack.value = value;
  }

  void clearAllields() {
    cardNumber.value = "";
    expiryDate.value = "";
    cvv.value = "";
    cardHolderName.value = "";
  }


  Future<bool> saveCard() async {
    isLoading.value = true;
    var response = await paymentService.addNewCard(cardNumber.toString(), parseToLocalDate(expiryDate.toString()), cvv.toString());
    isLoading.value = false;
    if (response == 200) {
      myCards.add(CreditCard(
        cardNumber: cardNumber.toString().replaceAll(' ', ''),
        expiryDate: expiryDate.toString(),
        cvv: cvv.toString(),
      ));
      Get.snackbar(
        "success", "card saved successfully",
        backgroundColor: EColors.success,
        duration: Duration(seconds: 1),
        colorText: EColors.white,
        icon: Icon(IconsaxPlusBold.card_tick, color: EColors.white),
      );// Navigate to connected cards screen
      return true;
    } else {
      Get.snackbar(
        'Error', 'saving card failed',
        backgroundColor: EColors.error,
        duration: Duration(seconds: 1),
        colorText: EColors.white,
        icon: Icon(IconsaxPlusBold.card_remove, color: EColors.white),
      );
      return false;
    }
  }

  Future<void> getCards() async {
    isLoading.value = true;
    try {
      var fetchedCards = await paymentService.getMyCards();
      if (fetchedCards.isNotEmpty) {
        myCards.assignAll(fetchedCards);
      }
    } catch (e) {
      return;
    }
    isLoading(false);
  }

  // Future<void> getActiveCards() async {
  //   isLoading.value = true;
  //   try {
  //     var fetchedCards = await paymentService.getActiveCards();
  //     if (fetchedCards.isNotEmpty) {
  //       myCards.assignAll(fetchedCards);
  //       return;
  //     }
  //   } catch (e) {
  //     return;
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> deleteCard(int cardId) async {
    var response = await paymentService.deleteCard(cardId);
    if (response) {
      myCards.removeWhere((card) => card.id == cardId);
      update();
      Get.snackbar("success", "card deleted successfully"); // Navigate to login screen
    } else {
      Get.snackbar('Error', 'deleting card failed');
    }
  }

  DateTime? parseToLocalDate(String input) {
  try {
    final parts = input.split('/');
    if (parts.length != 2) return null;

    final month = int.parse(parts[0]);
    final year = int.parse(parts[1]) + 2000;

    // Set it to the last day of that month
    final lastDay = DateTime(year, month + 1, 0);

    // Format it to ISO 8601 string: 'yyyy-MM-dd'
    final isoDate = "${lastDay.year.toString().padLeft(4, '0')}"
        "-${lastDay.month.toString().padLeft(2, '0')}"
        "-${lastDay.day.toString().padLeft(2, '0')}";
    return DateTime.tryParse(isoDate); // If you're using a LocalDate lib in Dart
  } catch (e) {
    return null;
  }
}

@override
  void onInit() {
    getCards();
    super.onInit();
  }


}
