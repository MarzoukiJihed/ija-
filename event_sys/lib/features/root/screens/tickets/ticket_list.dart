// ignore_for_file: unnecessary_const

import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/common/widgets/not_found/not_found_widget.dart';
import 'package:event_sys/controllers/order_controller.dart';
import 'package:event_sys/features/root/screens/tickets/ticket_info_screen.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../utils/helpers/helper_functions.dart';

class TicketListScreen extends StatelessWidget {
  const TicketListScreen({super.key});


  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    final OrderController orderController = Get.find();
    
    orderController.getMyOrders();

    return Scaffold(
      appBar: EAppBar(
        showBackArrow: false,
        title: Text("Tickets"),
      ),
      body: Obx(() {
        

        if (orderController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (orderController.myOrders.isEmpty) {
          return ENotFoundWidget(
            message: "Tickets Not Found",
            icon: IconsaxPlusLinear.ticket_expired,
            showActionButton: false,
          );
        }
        
        return Padding(
          padding: EdgeInsets.all(ESizes.defaultSpace),
          child: EListView(
            itemCount: orderController.myOrders.length,
            itemBuilder:(context, index) => Container(
              padding: EdgeInsets.all(ESizes.md),
              width: double.infinity,
              decoration: BoxDecoration(
                color: dark ? EColors.darkContainer : EColors.lightContainer,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          imageUrl: orderController.myOrders[index]["event"]["imageUrls"][0],
                          placeholder: (context, url) => Container(
                            height: 100,
                            width: 100,
                            color: EColors.grey,
                            child: Icon(Iconsax.image),
                          ),
                          errorWidget: (context, url, error) => Icon(Iconsax.image),
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        )
                      ),
                      SizedBox(width: ESizes.spaceBtwItems),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              orderController.myOrders[index]["event"]["title"],
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            SizedBox(height: ESizes.spaceBtwItems),
                            Text(
                              "${orderController.myOrders[index]["event"]["startDate"]} ${orderController.myOrders[index]["event"]["endDate"]}",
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
                                    orderController.myOrders[index]["event"]["location"],
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                                SizedBox(width: ESizes.spaceBtwItems),
                                Container(
                                  padding: EdgeInsets.symmetric(vertical: ESizes.sm / 2, horizontal: ESizes.sm),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: EColors.primary, width: 1),
                                    borderRadius: BorderRadius.circular(ESizes.sm),
                                  ),
                                  child: Text(
                                    "Paid",
                                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: EColors.primary),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: ESizes.spaceBtwItems),
                  Divider(indent: 5, endIndent: 5,),
                  SizedBox(height: ESizes.spaceBtwItems),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            side: BorderSide(color: EColors.buttonPrimary, width: 2),
                          ),
                          onPressed: () { }, 
                          child: Text("Cancel Booking", style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: EColors.buttonPrimary),),
                        ),
                      ),
                      SizedBox(width: ESizes.spaceBtwItems),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Get.to(() => TicketsScreen(), arguments: {"orderInfo" : orderController.myOrders[index]}), 
                          child: Text("View E-Ticket", style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: EColors.white,)),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );}
      )
    );
  }
}