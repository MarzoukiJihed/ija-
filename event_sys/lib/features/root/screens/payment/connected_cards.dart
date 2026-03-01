import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/common/widgets/not_found/not_found_widget.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/image_strings.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../controllers/card_controller.dart';
import 'add_new_card.dart';

class ConnectedCardsScreen extends StatelessWidget {
  ConnectedCardsScreen({super.key});

    final CardController cardController = Get.find();
    
  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    cardController.getCards();
    return Scaffold(
        bottomNavigationBar: ESingleButtonBottomNavigationBar(
          onPressed: () {
            Get.to(() => AddNewCardScreen());
          },
          child: Text(ETexts.addNewCard),
        ),
        appBar: EAppBar(
          showBackArrow: true,
          title: Text('Payment'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(ESizes.defaultSpace),
          child: Obx(() {
            if (cardController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
      
            if (cardController.myCards.isEmpty) {
              return ENotFoundWidget(
                icon: Iconsax.card_remove,
                message: "No cards found",
              );
            }
      
            return EListView(
              itemCount: cardController.myCards.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(
                    vertical: ESizes.lg,
                    horizontal: ESizes.md
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(ESizes.cardRadiusSm),
                    color: dark ? EColors.darkContainer : EColors.lightContainer,
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        cardController.detectCreditCardType(
                          cardController.myCards[index].cardNumber,
                        ) == 'Visa' ? EImages.visa : EImages.masterCard,
                        width: 40,
                        height: 30,
                      ),
                      const SizedBox(width: ESizes.md),
                      Text(
                        EFormatter.formatCreditCardNumber(
                          cardController.myCards[index].cardNumber,
                        ),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Spacer(),
                      // -- card status [expired, active]
                      Container(
                        decoration: BoxDecoration(
                          color: (cardController.myCards[index].isExpired ?? false)? Colors.red.withAlpha(25) : Colors.green.withAlpha(25),
                          borderRadius: BorderRadius.circular(ESizes.buttonRadius)
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: ESizes.sm / 4,
                          horizontal: ESizes.sm,
                        ),
                        child: Text(
                          (cardController.myCards[index].isExpired ?? false) ? "Expired" : "Active",
                          style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            color: (cardController.myCards[index].isExpired ?? false) ? Colors.red : Colors.green,
                          ),
                        ),
                      ),
                      const SizedBox(width: ESizes.spaceBtwItems),
                      // -- delete card
                      GestureDetector(
                        onTap: () {
                          Get.dialog(
                            AlertDialog(
                              backgroundColor: dark ? EColors.darkContainer : EColors.lightContainer,
                              title: Text("Delete Card", textAlign: TextAlign.center,),
                              content: Text("Are you sure you want to delete this card?", textAlign: TextAlign.center,),
                              actions: [
                                SizedBox(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              vertical: ESizes.md,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                                            ),
                                          ),
                                          onPressed: () {
                                            Get.back(); // Close the dialog
                                            cardController.deleteCard(cardController.myCards[index].id);
                                          },
                                          child: Text("Delete"),
                                        ),
                                      ),
                                      SizedBox(
                                        height: ESizes.sm,
                                      ),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              vertical: ESizes.md,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                                            ),
                                            backgroundColor: Colors.red,
                                          ),
                                          onPressed: () => Get.back(),
                                          child: Text("Cancel"),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                        child: Icon(
                          Iconsax.trash,
                          color: Colors.red,
                          size: 20,
                        ),
                      )
                    ],
                  ),
                );
              },
            );} 
          ),
        )
      );
  }

}
