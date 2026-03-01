import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:event_sys/features/root/screens/event/configure_q_and_a.dart';
import 'package:event_sys/features/root/screens/event/edit_event_screen.dart';
import 'package:event_sys/features/root/screens/stats/event_stats_screen.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../utils/constants/colors.dart';

class EManageEventScreen extends StatelessWidget {
  const EManageEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EventController eventController = Get.find();
    final dark = EHelperFunctions.isDarkMode(context);
    eventController.getMyEvents();
    return Obx((){
    return Scaffold(
          appBar: EAppBar(
            title: Text('My Events'),
            showBackArrow: true,
          ),
          body: Padding(
            padding: EdgeInsets.all(ESizes.defaultSpace),
            child: SingleChildScrollView(
              child: EListView(
                itemCount: eventController.myEvents.length, 
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: dark ? EColors.darkContainer : EColors.lightContainer,
                      borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                    ),
                    padding: EdgeInsets.all(ESizes.md),
                    child: Column(
                      children: [
                        ListTile(
                          isThreeLine: true,
                          onTap: () => Get.to(() => EventStatsScreen(
                            event: eventController.myEvents[index],
                          )),
                          contentPadding: EdgeInsets.zero,
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(ESizes.borderRadiusMd),
                            child: CachedNetworkImage(imageUrl: eventController.myEvents[index].imageUrls[0], width: 80, height: 100, fit: BoxFit.cover,),
                          ),
                          trailing: Icon(IconsaxPlusLinear.arrow_right_3, size: 20, color: EColors.primary,),
                          title: Text('${eventController.myEvents[index].title}'),
                          subtitle: Text(EFormatter.beautifiedDateFormat(
                            eventController.myEvents[index].startDate,
                            newFormat: 'dd MMM yyyy',
                          ),
                          style: Theme.of(context).textTheme.bodySmall,),
                        ),
                        // SizedBox(height: ESizes.sm),
                        // Divider(),
                        SizedBox(height: ESizes.sm),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: EColors.primary,
                                  padding: EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
                                ),
                                onPressed: () => Get.to(() => EditEvent(eventId:eventController.myEvents[index].id)),  
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(IconsaxPlusLinear.edit, color: EColors.white,),
                                    const SizedBox(width: ESizes.sm),
                                    Text('Edit', style: Theme.of(context).textTheme.bodySmall!.apply(color: EColors.white),),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: ESizes.spaceBtwItems),
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: EColors.primary.withAlpha(15),
                                  side: BorderSide(width: 1.5, color: EColors.primary.withAlpha(15)),
                                  padding: EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
                                ),
                                onPressed: () => eventController.deleteEvent(eventController.myEvents[index].id),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(IconsaxPlusLinear.trash, color: EColors.primary,),
                                    const SizedBox(width: ESizes.sm),
                                    Text('Delete', style: Theme.of(context).textTheme.bodySmall!.apply(color: EColors.primary),),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: ESizes.sm),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            
                            borderRadius: BorderRadius.circular(ESizes.buttonRadius),
                            gradient: EColors.linearGradient
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              padding: EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
                            ),
                            onPressed: () => Get.to(() => ConfigureQAndA(eventId: eventController.myEvents[index].id,)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(IconsaxPlusBold.cpu_setting, color: EColors.white, size: 24,),
                                const SizedBox(width: ESizes.sm),
                                Text('Configure Q&A', style: Theme.of(context).textTheme.bodySmall!.apply(color: EColors.white),),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  );
                }
              ),
            )
          ),
        );
      }
    );
  }
}