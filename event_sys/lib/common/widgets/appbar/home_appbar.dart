import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_sys/features/personalization/screens/notifications/notification_screen.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/device/device_utility.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../controllers/notification_controller.dart';
import '../../../controllers/user_controller.dart';


class EHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final WebsocketController websocketController = Get.find<WebsocketController>();

    final UserController userController = Get.find();

    final dark = EHelperFunctions.isDarkMode(context);

    userController.getMyDetails();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
      child: Obx(() => AppBar(
        centerTitle: EDeviceUtils.isIOS() ? true : false,
        actions: [
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(
                    () => ENotificationScreen(),
                    transition: Transition.upToDown
                  );
                },
                child: Icon(
                  IconsaxPlusLinear.notification, 
                  size: 30,
                ),
              ),

              websocketController.notifications.any(
                (notification) => notification.isRead == false
                ) || websocketController.notifications.isNotEmpty ? Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle
                  )
                )
              ) : SizedBox.shrink()
            ]
          ),
        ],
        leading: CircleAvatar(
        
          backgroundImage: (userController.me.value?.profilePicture != null && userController.me.value?.profilePicture != "")
            ? CachedNetworkImageProvider(userController.me.value!.profilePicture!) as ImageProvider
            : null,
        
          backgroundColor: userController.me.value?.profilePicture != null && userController.me.value?.profilePicture != ""
            ? null : dark ? EColors.darkContainer : EColors.lightContainer ,
        
          child: userController.me.value?.profilePicture == null || userController.me.value?.profilePicture == ""
            ? Icon(
                Iconsax.user,
                color: dark ? EColors.darkergrey : EColors.grey,
              ) : null,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateTime.now().hour < 12 ? "Good Morning" : DateTime.now().hour < 17 ? "Good Afternoon" : "Good Evening",
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              "${userController.me.value?.firstName.capitalizeFirst} ${userController.me.value?.lastName.capitalizeFirst}",
              style: Theme.of(context).textTheme.titleLarge,

            ),
          ],
        ),
      ),
    ));
  }
  
  @override
  Size get preferredSize => Size.fromHeight(EDeviceUtils.getAppBarHeight() + (ESizes.sm * 2));
}
