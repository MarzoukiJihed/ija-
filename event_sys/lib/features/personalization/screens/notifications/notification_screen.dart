import 'package:event_sys/controllers/notification_controller.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import 'widgets/custom_notification_tile.dart';

class ENotificationScreen extends StatelessWidget {
  const ENotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WebsocketController websocketController = Get.find<WebsocketController>();

    return Scaffold(

      appBar: EAppBar(
        title: const Text('Notifications'),
        showBackArrow: true,

      ),
      body: Padding(
        padding: const EdgeInsets.all(ESizes.defaultSpace),
        child: Obx(() {

          if (websocketController.notifications.isEmpty) {
            return const Center(child: Text('No notifications yet'));
          }
          
          return ListView.separated(
            itemBuilder: (context,index) => GestureDetector(
              child: ENotificationTile(
                content: websocketController.notifications[index].content ?? '',
                topic: websocketController.notifications[index].topic ?? 'Unknown',
                timeStamp: websocketController.notifications[index].timestamp ?? DateTime.now(),
              ),
            ),
            separatorBuilder: (_,__) => const SizedBox(height: ESizes.spaceBtwItems, width: 0),
            itemCount: websocketController.notifications.length,);
          }
          
        ),
      ),
    );
  }
}
