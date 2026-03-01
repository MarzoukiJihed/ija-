

import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/controllers/card_controller.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/features/root/screens/tickets/widgets/ticket_info_container.dart';

import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import 'downlaod_image/ticket_export.dart';
import 'widgets/codeqr_container.dart';
import 'widgets/event_info_container.dart';
import 'widgets/payment_method_container.dart';
import 'widgets/user_info_container.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen ({super.key});
 
  @override
  Widget build(BuildContext context) {

    final GlobalKey globalKey = GlobalKey();

    final UserController userController = Get.find();

    userController.getUser(Get.arguments["orderInfo"]["event"]["organizerId"]);

    
    return Scaffold(
      appBar: EAppBar(
        title: Text("Tickets"),
        showBackArrow: true,
      ),
      bottomNavigationBar: ESingleButtonBottomNavigationBar(
        onPressed: () async {
          TicketExporter.exportTicketAsImage(globalKey);
        },
        child: Text("Download Ticket")
      ),
      body: RepaintBoundary(
        key: globalKey,
        child: Obx(() => SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.all(ESizes.defaultSpace),
                child: Column(
                  children: [
                      
                    CodeQrContainer(
                      orderId: Get.arguments["orderInfo"]["orderId"],
                    ),
                    SizedBox(height: ESizes.spaceBtwItems),
                      
                    EventInfoContainer(
                      title: Get.arguments["orderInfo"]["event"]["title"],
                      startDate: Get.arguments["orderInfo"]["event"]["startDate"],
                      endDate: Get.arguments["orderInfo"]["event"]["endDate"],
                      location: Get.arguments["orderInfo"]["event"]["location"],
                      organizer: "${userController.user.value?.firstName.capitalizeFirst} ${userController.user.value?.lastName.capitalizeFirst}",
                    ),
                    SizedBox(height: ESizes.spaceBtwItems),
                      
                    UserInfoContainer(),
                    SizedBox(height: ESizes.spaceBtwItems),
                      
                    TicketInfoContainer(
                      purchasedTickets: Get.arguments["orderInfo"]["tickets"], 
                      totalPrice: Get.arguments["orderInfo"]["tickets"]
                        .fold(0.0, (sum, ticket) => sum + (ticket["subtotal"] ?? 0.0)),
                      tax: Get.arguments["orderInfo"]["tickets"]
                        .fold(0.0, (sum, ticket) => sum + (ticket["subtotal"] ?? 0.0)) * 0.05,
                    ),
                    SizedBox(height: ESizes.spaceBtwItems),
                      
                    PaymentMethodContainer(
                      orderId: Get.arguments["orderInfo"]["orderId"],
                      cardType: Get.find<CardController>().detectCreditCardType(Get.arguments["orderInfo"]["card"]["cardNumber"]),
                    ),
                    
                  ],
                ),
              ),
            ),
        ),
        )
    );
  }

}

