import 'package:event_sys/controllers/card_controller.dart';
import 'package:event_sys/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/formatters/formatter.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EpaymentMethod extends StatelessWidget {
  const EpaymentMethod({
    super.key,
    required this.value,
    required this.title,
    required this.cardController,
  });

  final String title;
  final int value;
  final CardController cardController;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Obx(() => Container(
          alignment: Alignment.center,
          height: 80,
          decoration: BoxDecoration(
            color: dark ? EColors.darkContainer : EColors.lightContainer,
            borderRadius: BorderRadius.circular(15),
          ),
          child: RadioListTile(
            value: value,
            groupValue: cardController.selectedValue.value,
            onChanged: (int? value) {
              cardController.updateSelectedValue(value!);
            },
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.center, // Center items vertically
              children: [
                // MasterCard logo on the left
                Image.asset(
                  cardController.detectCreditCardType(
                    title
                  ) == "Visa" ? EImages.visa : EImages.masterCard,
                  width: 40,
                  height: 30,
                ),
                SizedBox(width: 10),
                // Masked card number
                Text(
                  EFormatter.formatCreditCardNumber(title),
                  style: TextStyle(fontSize: 18, letterSpacing: 1.5),
                ),
              ],
            ),
            controlAffinity: ListTileControlAffinity.trailing,
            activeColor: EColors.primary,
            tileColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
            ),
            contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16), // Adjust padding as needed
          ),
        ));
  }
}
