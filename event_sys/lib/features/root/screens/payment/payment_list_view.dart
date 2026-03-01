import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/common/widgets/login_signup/form_divider.dart';
import 'package:event_sys/common/widgets/section_heading/section_header.dart';
import 'package:event_sys/controllers/card_controller.dart';
import 'package:event_sys/features/root/screens/payment/add_new_card.dart';
import 'package:event_sys/features/root/screens/payment/review_summary_screen.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import 'widgets/payment_method_list_tile.dart';

class PaymentlistviewScreen extends StatelessWidget {
  PaymentlistviewScreen({super.key});

  final CardController cardController = Get.find();

  @override
  Widget build(BuildContext context) {

    return Obx(() {
      var activeCards = cardController.myCards
                .where((card) => !(card.isExpired ?? false));
                
      return Scaffold(
        appBar: EAppBar(
          showBackArrow: true,
          title: Text('Payment'),
        ),
      
        bottomNavigationBar: ESingleButtonBottomNavigationBar(
            onPressed: activeCards.isNotEmpty == true ? 
            () { 
              Get.to(() => ReviewSummaryScreen(), arguments: {
                "eventId": Get.arguments["eventId"],
                "tickets": Get.arguments["tickets"],
                "cardId": cardController.myCards[cardController.selectedValue.value].id,
              });
            } : null, 
            child: Text(ETexts.eContinue)
          ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
            children: [
              ESectionHeading(
                title: "Pay With Debit/Credit Card",
                showActionButton: false,
              ),
              SizedBox(height: 20),

              if (activeCards.isNotEmpty == true) ...[
                 EListView(
                    itemCount: cardController.myCards.length, 
                    itemBuilder: (_, int index) => EpaymentMethod(
                      value: index, 
                      title: cardController.myCards[index].cardNumber, 
                      cardController: cardController
                    )
                  ),
                
                SizedBox(height: ESizes.spaceBtwSections),

                EFormDivider(
                  dividerText: "OR",
                ),
              ] else ...[
                Text(
                  "I guess you still have not added any card, please add a card to proceed.",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
              SizedBox(
                height: ESizes.spaceBtwSections,
              ),

              SizedBox(
                width: double.infinity,
                child: TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: ESizes.lg
                    ),
                    backgroundColor: EColors.primary.withAlpha(50),
                    foregroundColor: EColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(ESizes.buttonRadius),
                    )
                  ),
                  onPressed: () {
                    Get.to(() => AddNewCardScreen());
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Iconsax.card_add,
                        color: EColors.primary,
                      ),
                      SizedBox(width: ESizes.sm,),
                      Text("Add Card"),
                    ],
                  )
                ),
              )


            ],
          ),
        ),
      );
    }
    );
}

}