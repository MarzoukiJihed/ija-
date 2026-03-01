import 'package:event_sys/features/auth/controllers/dynamic_ui/toggling_controller.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';

class NotificationSettingScreen extends StatelessWidget {
  const NotificationSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TogglingController togglingController = Get.put(TogglingController());
    return Obx(() =>
       Scaffold(

        appBar: EAppBar(
          title: const Text('Notifications Settings'),
          showBackArrow: true,
      
        ),
        body: (
        Column(
          children: [
            SizedBox(height:ESizes.spaceBtwSections),
            SwitchListTile(
            
              title:Text('New follower Notifications',style: Theme.of(context).textTheme.bodyLarge,),
              value: togglingController.newFollowerNotifications.value,
              onChanged: (value) {
                togglingController.toggleSwitch(togglingController.newFollowerNotifications);
              },
            ),
            SizedBox(height:ESizes.spaceBtwSections),
            SwitchListTile(
              title: const Text('Event Notifications'),
              value: togglingController.eventNotifications.value,
              onChanged: (value) {
                togglingController.toggleSwitch(togglingController.eventNotifications);
              },
            ),
            SizedBox(height:ESizes.spaceBtwSections),
            SwitchListTile(
              title: const Text('Event Reminder Notifications'),
              value: togglingController.eventReminderNotifications.value,
              onChanged: (value) {
                togglingController.toggleSwitch(togglingController.eventReminderNotifications);
              },
            ),
          ],
        )
        ),
      ),
    );
  }
}