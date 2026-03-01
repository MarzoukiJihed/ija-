import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:event_sys/utils/validators/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import 'package:vibration/vibration.dart';

import '../../../../controllers/card_controller.dart';
import 'payment_list_view.dart';// Import du contrôleur

class AddNewCardScreen extends StatelessWidget {
  AddNewCardScreen({super.key});

  final CardController cardController = Get.find();
  final FocusNode cvvFocusNode = FocusNode(); // Focus node for CVV field
  
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final TextEditingController cardHolderNameController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    final formKey = GlobalKey<FormState>();
    // Listen for focus changes and flip the card back when focus is lost
    cvvFocusNode.addListener(() {
      if (!cvvFocusNode.hasFocus) {
        cardController.toggleCard(false); // Flip back to the front when focus is lost
      }
    });

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // Unfocus all fields when tapping outside
      },
      child: Scaffold(

        bottomNavigationBar: ESingleButtonBottomNavigationBar(
          onPressed: () async {
            if (formKey.currentState!.validate()) {
              var success = await cardController.saveCard();
              if (success) {
                Future.delayed(const Duration(milliseconds: 1500), () {
                  Get.back(); // Use result if you want to trigger a refresh
                });
              } else {
                Vibration.vibrate(
                  pattern: [0, 100, 50, 50],
                  sharpness: 0.1
                );
              }
              cardNumberController.clear();
              expiryDateController.clear();
              cvvController.clear();
              cardHolderNameController.clear();
              cardController.clearAllields();
            } else {
              Vibration.vibrate(
                pattern: [0, 100, 50, 50],
                sharpness: 0.1
              );
            }
            cardNumberController.clear();
            expiryDateController.clear();
            cvvController.clear();
            cardHolderNameController.clear();
            cardController.clearAllields();
          }, 
          child: Text(ETexts.eSave)
        ),

        appBar: EAppBar(
          title: Text(ETexts.addNewCard),
          showBackArrow: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(ESizes.defaultSpace),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  // Credit Card with reactive flipping
                  Obx(
                    () => CreditCardWidget(
                        enableFloatingCard: true,
                        isHolderNameVisible: true,
                        obscureCardNumber: false,
                        cardType: cardController.cardType.value,
                        cardBgColor: EColors.primary,
                        cardNumber: cardController.cardNumber.value,
                        expiryDate: cardController.expiryDate.value,
                        cardHolderName: cardController.cardHolderName.value,
                        cvvCode: cardController.cvv.value,
                        showBackView: cardController.showBack.value,
                        onCreditCardWidgetChange: (CreditCardBrand brand) {
                          // Use a Future.microtask to update the state after build
                          Future.microtask(() {
                            cardController.cardType.value = brand.brandName ?? CardType.otherBrand;
                          });
                        },
              
                      ),
                  ),
                  SizedBox(height: ESizes.spaceBtwSections),
              
                  TextFormField(
                    controller: cardHolderNameController,
                    onChanged: (value) {
                      // make the first letter uppercase
                      String formattedValue = value.trim().capitalize!;
                      cardController.cardHolderName.value = formattedValue;
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.user),
                      hintText: ETexts.cardHolderName,
                    ),
                  ),
                  SizedBox(height: ESizes.spaceBtwItems),
              
                  TextFormField(
                    validator: (value) => EValidator.validateCardNumber(value),
                    controller: cardNumberController,
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
              
                      // Save the cursor position
                      int cursorPosition = cardNumberController.selection.baseOffset;
              
                      // Remove spaces to get raw number
                      String rawValue = value.replaceAll(' ', '');
              
                      // Format the number (add a space every 4 digits)
                      String formattedValue = rawValue.replaceAllMapped(RegExp(r".{1,4}"), (match) => "${match.group(0)} ");
              
                      // Trim any extra trailing spaces
                      formattedValue = formattedValue.trimRight();
              
                      // Adjust cursor position when deleting
                      if (value.length > formattedValue.length) {
                        cursorPosition--;
                      } else if (value.length < formattedValue.length) {
                        cursorPosition++;
                      }
              
                      // Ensure cursor stays within bounds
                      cursorPosition = cursorPosition.clamp(0, formattedValue.length);
              
                      // Update the text field with the formatted value
                      cardNumberController.value = TextEditingValue(
                        text: formattedValue,
                        selection: TextSelection.collapsed(offset: cursorPosition),
                      );
              
              
                      // Store raw value (without spaces) in the controller
                      cardController.cardNumber.value = formattedValue;
                      cardController.updateCardType(rawValue); // Detect card type
                    },
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(19)
                    ],
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.card),
                      hintText: ETexts.cardNumber,
                    ),
                  ),
                  SizedBox(height: ESizes.spaceBtwItems),
              
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          validator: (value) => EValidator.validateExpiryDate(value),
                          controller: expiryDateController,
                          onChanged: (value) {
                            // If the last character is '/' and the user is trying to delete, remove it
                            if (value.endsWith('/')) {
                              value = value.substring(0, value.length - 1);
                            } 
                            // If the length is 2 and '/' is not present, add it
                            else if (value.length == 2 && !value.contains('/')) {
                              value = "$value/";
                            }
                            
                            expiryDateController.value = TextEditingValue(
                              text: value,
                              selection: TextSelection.collapsed(offset: value.length),
                            );
                            cardController.expiryDate.value = value;
                          },
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Iconsax.calendar_2),
                            hintText: ETexts.expiryDate,
                          ),
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(5),
                          ],
                        ),
                      ),
                      SizedBox(width: ESizes.spaceBtwItems),
                      Expanded(
                        child: TextFormField(
                          validator: (value) => EValidator.validateCvv(value),
                          controller: cvvController,
                          obscureText: true,
                          keyboardType: TextInputType.number,
                          focusNode: cvvFocusNode,
                          onChanged: (value) => cardController.cvv.value = value, // Assign the focus node
                          onTap: () => cardController.toggleCard(true), // Flip to back on tap
                          decoration: InputDecoration(
                            prefixIcon: Icon(Iconsax.password_check),
                            hintText: ETexts.cvv,
                          ),
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(3),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ESizes.spaceBtwSections),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}