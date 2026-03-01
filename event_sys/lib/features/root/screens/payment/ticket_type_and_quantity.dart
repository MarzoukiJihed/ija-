
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:event_sys/features/root/screens/payment/payment_list_view.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../common/widgets/not_found/not_found_widget.dart';
import '../../../../controllers/ticket_controller.dart';
import '../../../../utils/helpers/helper_functions.dart';

class TicketTypeAndQuantityScreen extends StatelessWidget {
  const TicketTypeAndQuantityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final EventController eventController = Get.find();
    final TicketController ticketController = Get.find();
    final int eventId = Get.arguments["eventId"];

    eventController.getEventById(eventId);
    ticketController.getTicketsByEventId(eventId);
    return Obx(() => ticketController.tickets.isNotEmpty ? Scaffold(
        appBar: EAppBar(
          showBackArrow: true,
          title: Text(ETexts.bookNow),
        ),
        bottomNavigationBar: ESingleButtonBottomNavigationBar(
          onPressed: ticketController.getTotalPrice() > 0 ? () {
            ticketController.updatePurchasedTickets();
            Get.to(() => PaymentlistviewScreen(), arguments: {
              "eventId": eventId,
              "tickets": ticketController.purchasedTickets,
            });
          } : null, 
          child: Text("Continue ${ticketController.getTotalPrice()} DT")
        ),
        body: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(ESizes.defaultSpace),
                child: EListView(
                  itemCount: ticketController.tickets.length,
                  itemBuilder: (_, index) => Container(
                    padding: EdgeInsets.all(ESizes.defaultSpace),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(ESizes.defaultSpace),
                        color: dark ? EColors.darkContainer : EColors.lightContainer,
                      ),
                      child: Column(
                        children: [
                          Text(
                            ticketController.tickets[index].type,
                            style: Theme.of(context).textTheme.titleLarge!.copyWith(color: EColors.primary),
                          ),
                          SizedBox(height: ESizes.spaceBtwItems,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Iconsax.calendar, color: EColors.dark,),
                                  SizedBox(width: ESizes.sm,),
                                  Text(
                                    EFormatter.beautifiedDateFormat(eventController.event.value!.startDate, newFormat: "dd MMM yyyy"),
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Iconsax.clock, color: EColors.dark,),
                                  SizedBox(width: ESizes.sm,),
                                  Text(
                                    "2 days",
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: ESizes.spaceBtwItems,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Available Seats",
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                ticketController.ticketMap[index]
                                [ticketController.ticketMap[index].keys.first].toString(),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          SizedBox(height: ESizes.spaceBtwItems,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Price",
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                "${ticketController.tickets[index].price} DT",
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          SizedBox(height: ESizes.spaceBtwItems,),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Quantity",
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: dark ? EColors.black : EColors.white,
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 40,
                                      height: 35,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.all(ESizes.sm),
                                          backgroundColor: EColors.primary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(ESizes.buttonRadius),
                                              bottomLeft: Radius.circular(ESizes.buttonRadius),
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          ticketController.decrementQuantity(index);
                                        },
                                        child: Icon(Icons.add, color: EColors.white,),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 40,
                                      child: Text(
                                        textAlign: TextAlign.center,
                                        "${ticketController.purchasedQuantity(index)}",
                                        style: Theme.of(context).textTheme.titleLarge,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 40,
                                      height: 35,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.all(ESizes.sm),
                                          backgroundColor: EColors.primary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(ESizes.buttonRadius),
                                              bottomRight: Radius.circular(ESizes.buttonRadius),
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          ticketController.incrementQuantity(index);
                                        },
                                        child: Icon(Icons.remove, color: EColors.white,),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                  ),
              ),
            ),
          ),
        ) : ENotFoundWidget(
          icon: Iconsax.ticket_expired,
          message: "No Tickets Type Available",
          showActionButton: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("It's Free",),
              SizedBox(width: ESizes.spaceBtwItems,),
              Icon(IconsaxPlusLinear.arrow_right, color: EColors.white,),
            ],
          ),
          onPressed: () {
            Get.to(() => PaymentlistviewScreen(), arguments: {
              "eventId": eventId,
              "tickets": ticketController.purchasedTickets,
            });
          },
        ),
    );
  }
}