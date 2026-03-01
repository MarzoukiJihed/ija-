

import 'package:event_sys/common/widgets/profile/simple_profile_picture.dart';
import 'package:event_sys/models/user.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../controllers/user_controller.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../../../controllers/follow_controller.dart';
import '../../../../personalization/screens/profile/user_profile.dart';

class EUserTile extends StatelessWidget {
  EUserTile({super.key, this.isOrganizer = false, this.user});

  final bool isOrganizer;
  final User? user;

  final followController = Get.find<FollowController>();
  
  final UserController userController = Get.find();



  @override
  Widget build(BuildContext context) {
    
    final dark = EHelperFunctions.isDarkMode(context);

    followController.checkFollowRelationShip(user?.id);

    return Obx(() {

      if (user == null) {
        return Text(ETexts.userNotFound);
      }

      return GestureDetector(
        onTap: () {
          Get.to(
            () => EUserProfileScreen(
              user: user!,
            ),
          );
        },
        child: 
        
        ListTile(
          contentPadding: EdgeInsets.all(0),
          leading: EUserProfileImageHandlerWidget(
            imageUrl: user?.profilePicture,
          ),
          title: Text(
            "${user!.firstName.capitalizeFirst} ${user!.lastName.capitalizeFirst}", 
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)
          ),
          subtitle: isOrganizer ? Text(ETexts.organizer, style: Theme.of(context).textTheme.bodySmall) : null,
          
          trailing: userController.me.value?.id != null && userController.me.value?.id != user?.id ? ElevatedButton(
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: followController.isFollowingMap[user?.id] != true ? EColors.primary : dark ? EColors.darkContainer : EColors.lightContainer,
                foregroundColor: followController.isFollowingMap[user?.id] != true ? EColors.white : dark ? EColors.white : EColors.dark,
                padding: EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ESizes.buttonRadius)
                ),
              ),
              onPressed: () async {
                if (user?.id != null) {
                  await followController.toggleFollow(user!.id);
                }
              },
              child: Text(
                followController.isFollowingMap[user?.id] == true 
                  ? 'Following'
                  : followController.isFollowingMeMap[user?.id] == true 
                    ? 'Follow Back' : 'Follow',              
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: followController.isFollowingMap[user?.id] != true ? EColors.white : null
                ))) : SizedBox.shrink(),
        ),     );    });  }
}