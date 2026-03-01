import 'package:event_sys/controllers/auth_controller.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:event_sys/controllers/follow_controller.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/features/personalization/screens/notifications/notofication_setting_screen.dart';
import 'package:event_sys/features/personalization/screens/profile/edit_user_profile.dart';
import 'package:event_sys/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:event_sys/features/root/screens/chat/chat_list_screen.dart';
import 'package:event_sys/features/root/screens/event/manage_event_screen.dart';
import 'package:event_sys/features/root/screens/payment/connected_cards.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/profile/profile_statistics_and_details.dart';
import '../../../../utils/constants/colors.dart';
import '../../controllers/dynamic_ui/theme_mode_controller.dart';

class UserProfileScreen extends StatelessWidget {
  UserProfileScreen({super.key});


  final ThemeController themeController = Get.find();

  final AuthController authController = Get.find();

  final UserController userController = Get.find();

  final FollowController followController = Get.find();

  final EventController eventController = Get.find();

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);
  
    userController.getMyDetails();

    eventController.getMyEvents();

    if (userController.me.value?.id != null) {
      followController.getFollowers(userController.me.value?.id);
      followController.getFollowing(userController.me.value?.id);
    }
    
    return Scaffold(
      appBar: EAppBar(
      ),

      body: Obx(() => SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(ESizes.defaultSpace),
            child: Column(
              children: [
                EUserStatsWidget(
                  imageUrl: userController.me.value?.profilePicture,
                  fullName: "${userController.me.value?.firstName.capitalizeFirst ?? ''} ${userController.me.value?.lastName.capitalizeFirst ?? ''}",
                  events: eventController.myEvents.length,
                  followers: followController.followers,
                  following: followController.following,
                  isProfilePicEditable: false,
                  isVerified: userController.me.value?.roles.contains("CREATOR") ?? false,
                ),
                
                SizedBox(height: ESizes.spaceBtwItems),
        
                Column(
                  children: [
                    if (userController.me.value?.roles.contains("CREATOR") ?? false)
                      EProfileMenu(
                        onPressed: () => Get.to(() => const EManageEventScreen()), 
                        title: "Manage Events", 
                        icon: Iconsax.calendar_1,
                        showCreatorBadge: userController.me.value?.roles.contains("CREATOR") ?? false,
                      ),
        
                    EProfileMenu(
                      onPressed: () => Get.to(() => const EChatListScreen()),
                      title: "My Messages", 
                      icon: Iconsax.message,
                    ),
        
                    Divider(
                      color: dark ? EColors.darkergrey : EColors.grey,
                    ),
        
                    EProfileMenu(
                      onPressed: () => Get.to(() => const EditProfileScreen()),
                      title: "Profile", 
                      icon: Iconsax.user_edit,
                    ),
        
                    EProfileMenu(
                      onPressed: () => Get.to(() => NotificationSettingScreen()),
                      title: "Notification", 
                      icon: Iconsax.notification,
                    ),
        
                    EProfileMenu(
                      onPressed: () => Get.to(() => ConnectedCardsScreen()),
                      title: "Payment", 
                      icon: Iconsax.wallet_3,
                    ),
        
                    EProfileMenu(
                      onPressed: () { },
                      title: "Security",
                      icon: Iconsax.shield_tick,
                    ),
        
                    EProfileMenu(
                      onPressed: () { },
                      title: "Language",
                      icon: Iconsax.global,
                      showArrow: false,
                      action: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        spacing: 5,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("English (US)", style: Theme.of(context).textTheme.bodyLarge),
                          Icon(Iconsax.arrow_right_34, size: 18,),
                        ],
                      )
                    ),
        
                    EProfileMenu(
                      onPressed: () { },
                      title: "Dark Mode",
                      icon: Iconsax.moon,
                      showArrow: false,
                      action:  Obx(
                        () => Transform.scale(
                          scale: 0.8,
                          child: Switch(
                              activeColor: EColors.primary,
                              value: themeController.isDarkMode.value,
                              onChanged: (value) => themeController.toggleTheme(),
                          ),
                        ),
                      ),
                    ),
        
                    EProfileMenu(
                      onPressed: () { },
                      title: "Rate Us",
                      icon: Iconsax.star,
                    ),
        
                    EProfileMenu(
                      showArrow: false,
                      onPressed: () {
                        authController.logout();
                      },
                      title: "Logout",
                      icon: Iconsax.logout,
                      color: EColors.error,
                      action: SizedBox(),
                    ),
                  ],
                ) 
        
              ],
            ),
          ),
        ),
      ),
    );
  }
}