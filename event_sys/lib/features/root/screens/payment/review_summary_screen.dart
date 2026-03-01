import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/controllers/card_controller.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:event_sys/controllers/order_controller.dart';
import 'package:event_sys/controllers/ticket_controller.dart';
import 'package:event_sys/features/root/screens/tickets/widgets/ticket_info_container.dart';
import 'package:event_sys/features/root/screens/tickets/widgets/user_info_container.dart';
import 'package:event_sys/models/credit_card.dart';
import 'package:event_sys/navigation_menu.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/formatters/formatter.dart';

class ReviewSummaryScreen extends StatelessWidget {
  ReviewSummaryScreen({super.key});

  final EventController eventController = Get.find();
  final TicketController ticketController = Get.find();
  final CardController cardController = Get.find();
  final OrderController orderController = Get.find();

  @override
  Widget build(BuildContext context) {

    eventController.getEventById(Get.arguments["eventId"]);

    var card = cardController.myCards.firstWhere((element) => element.id == Get.arguments["cardId"]);
    
    var tickets = Get.arguments["tickets"] as List<Map<String, dynamic>>;
    
    debugPrint(Get.arguments["cardId"].toString());
    return Scaffold(
      bottomNavigationBar: ESingleButtonBottomNavigationBar(
        onPressed: (){
          if (calculateTotalPrice() + calculateTax() < card.balance) {
            AwesomeDialog(
            context: context,
              dialogType: DialogType.success,
              animType: AnimType.scale,
              title: 'Success',
              desc: 'Your payment was successful',
              btnOkOnPress: () {
                orderController.createOrder(
                  Get.arguments["eventId"],
                  card.id,
                  tickets,
                );
                Get.offAll(() => ENavigationMenu());
              },
              btnOkIcon: Iconsax.tick_circle,
              btnOkColor: EColors.success,
            ).show();
          } else {
            AwesomeDialog(
            context: context,
              dialogType: DialogType.error,
              animType: AnimType.scale,
              title: 'Error',
              desc: 'Insufficient funds',
              btnOkOnPress: () {
                Get.back();
              },
              btnOkIcon: Iconsax.tick_circle,
              btnOkColor: EColors.error,
            ).show();
          }
          
        },
        child: Text(ETexts.eContinue)
      ),
      appBar: EAppBar(
        title: Text("Review Summary"),  
        showBackArrow: true,
      ),
      body: Obx(() => SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(ESizes.defaultSpace),
            child: Column(
              children: [
                EEventListTile(
                  eventName: eventController.event.value!.title,
                  eventImage: eventController.event.value!.imageUrls[0],
                  eventDate: eventController.event.value!.startDate,
                  eventTime: eventController.event.value!.endDate,
                  eventLocation: eventController.event.value!.location,
                ),
                SizedBox(height: ESizes.spaceBtwItems),
          
                UserInfoContainer(),
                SizedBox(height: ESizes.spaceBtwItems),
          
                TicketInfoContainer(
                  totalPrice: calculateTotalPrice(),
                  tax: calculateTax(),
                  purchasedTickets: tickets,
                ),
                SizedBox(height: ESizes.spaceBtwItems),
                
                ECardTile(card: card,),
              ],
            )
          ),
        ),
      )
    );
  }
  // calculate total price then return it
  double calculateTotalPrice() {
    double totalPrice = 0;
    for (var ticket in ticketController.purchasedTickets) {
      totalPrice += (ticket["price"] * ticket["quantity"]);
    }
    return totalPrice;
  }

  // calculate tax then return it
  double calculateTax() {
    return calculateTotalPrice() * 0.05;
  }
}


class ECardTile extends StatelessWidget {
  ECardTile({
    super.key,
    required this.card
  });
  
  final CardController cardController = Get.find();

  final CreditCard card;

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: ESizes.md,
        horizontal: ESizes.md
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.defaultSpace),
        color: dark ? EColors.darkContainer : EColors.lightContainer,
      ),
      child: Row(
        children: [
          Image.asset(
            cardController.detectCreditCardType(
              card.cardNumber,
            ) == 'Visa' ? EImages.visa : EImages.masterCard,
            width: 40,
            height: 30,
          ),
          const SizedBox(width: ESizes.md),
          Text(
            EFormatter.formatCreditCardNumber(
              card.cardNumber,
            ),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Spacer(),
          TextButton(
            
            onPressed: () {
              Get.back();
            },
            child: Text(
              "Change",
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: EColors.primary),
            ),
          )
        ],
      ),
    );
  }
}

class EEventListTile extends StatelessWidget {
  const EEventListTile({
    super.key,
    required this.eventName, 
    required this.eventImage, 
    required this.eventDate, 
    required this.eventTime, 
    required this.eventLocation,
  });

  final String eventName, eventImage;
  final String eventDate, eventTime;
  final String eventLocation;

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    return Container(
      padding: EdgeInsets.all(ESizes.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.defaultSpace),
        color: dark ? EColors.darkContainer : EColors.lightContainer,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
            child: CachedNetworkImage(
              imageUrl: eventImage,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            )
          ),
          SizedBox(width: ESizes.spaceBtwItems),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eventName,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(height: ESizes.spaceBtwItems),
                Text(
                  "$eventDate - $eventTime",
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: EColors.primary),
                ),
                SizedBox(height: ESizes.spaceBtwItems),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Iconsax.location5, color: EColors.primary, size: 18,),
                    SizedBox(width: ESizes.spaceBtwItems),
                    Expanded(
                      child: Text(
                        eventLocation,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      )
    );
  }
}