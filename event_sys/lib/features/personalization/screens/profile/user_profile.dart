
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/profile/profile_statistics_and_details.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:event_sys/controllers/follow_controller.dart';
import 'package:event_sys/models/user.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../controllers/chat_controller.dart';
import '../../../../controllers/user_controller.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../root/screens/chat/messages_screen.dart';

class EUserProfileScreen extends StatelessWidget {
  const EUserProfileScreen({
    super.key,
    required this.user
  });

  final User user;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final FollowController followController = Get.find();

    followController.getFollowers(user.id);
    followController.getFollowing(user.id);
    followController.checkFollowRelationShip(user.id);

    return Obx(() => DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: EAppBar(
            title: Text('Profile'),
            showBackArrow: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(ESizes.defaultSpace),
            child: Column(
              children: [
                EUserStatsWidget(
                  imageUrl: user.profilePicture,
                  isVerified: user.roles.contains("CREATOR"),
                  isProfilePicEditable: false,
                  fullName: "${user.firstName} ${user.lastName}",
                  events: Get.find<EventController>().events.where((event) => event.organizerId == user.id).length,
                  followers: followController.followers, 
                  following: followController.following,
                ),
                SizedBox(height: ESizes.spaceBtwItems),
        
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: followController.isFollowingMap[user.id] != true ? EColors.primary : dark ? EColors.darkContainer : EColors.lightContainer,
                          foregroundColor: followController.isFollowingMap[user.id] != true ? EColors.white : dark ? EColors.white : EColors.dark,
                          padding: EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(ESizes.buttonRadius)
                          ),
                        ),
                        onPressed: () async {
                          await followController.toggleFollow(user.id);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (followController.isFollowingMap[user.id] != true) ...[
                              Icon(IconsaxPlusLinear.profile_add, 
                                color: EColors.white,
                                size: ESizes.iconMd
                              ),
                              SizedBox(width: ESizes.sm),
                            ],
                            Text(
                              followController.isFollowingMap[user.id] == true
                                  ? 'Following'
                                  : followController.isFollowingMeMap[user.id] == true
                                      ? 'Follow Back'
                                      : 'Follow',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: followController.isFollowingMap[user.id] != true ? EColors.white : dark ? EColors.white
                                        : EColors.black,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),                  SizedBox(width: ESizes.spaceBtwItems),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          int senderId = Get.find<UserController>().me.value!.id;
                          int recipientId = user.id;
                          final chatController = Get.find<ChatController>();
                          await chatController.createChat(senderId.toString(), recipientId.toString());
                          
                          await Get.to(() => EChatScreen(
                            sender: Get.find<UserController>().me.value!,
                            receiver: user,
                            chat: chatController.createdOrSelectedChat.value,
                          ));
                                              },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: ESizes.sm),
                          backgroundColor:  dark ? EColors.darkContainer : EColors.primary.withAlpha(15),
                          foregroundColor: dark ? Colors.white : EColors.primary,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              IconsaxPlusLinear.messages_2, 
                              color: dark ? Colors.white : EColors.primary, 
                              size: ESizes.iconMd
                            ),
                            SizedBox(width: ESizes.sm),
                            Text("Message"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ESizes.spaceBtwSections),
        
                /// 🔥 TabBar here
                TabBar(
                  indicatorColor: EColors.primary,
                  labelColor: EColors.primary,
                  labelPadding: EdgeInsets.all(0),
                  padding: EdgeInsets.all(0),
                  labelStyle: Theme.of(context).textTheme.bodyLarge,
                  tabs: [
                    Tab(text: "Events"),
                    Tab(text: "Collections"),
                    Tab(text: "About"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}