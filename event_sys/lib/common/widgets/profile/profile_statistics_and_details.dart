import 'package:event_sys/common/widgets/profile/editable_profile_picture.dart';
import 'package:event_sys/features/root/screens/event/interested_users_screen.dart';
import 'package:event_sys/models/user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../features/personalization/screens/profile/widgets/counter_widget.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../custom_divider/vertical_divider.dart';

class EUserStatsWidget extends StatelessWidget {
  const EUserStatsWidget({
    required this.fullName,
    required this.events,
    required this.followers,
    required this.following,
    this.isProfilePicEditable = true,
    this.isVerified = false,
    this.imageUrl,
    super.key,
  });

  final String fullName;
  final int events;
  final RxList<User> followers;
  final RxList<User> following;
  final String? imageUrl;
  final bool? isProfilePicEditable;
  final bool? isVerified;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        EEditableProfilePicture(
          isEditable: isProfilePicEditable,
          imageUrl: imageUrl,
        ),
        SizedBox(height: ESizes.spaceBtwItems),
                
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(fullName, style: Theme.of(context).textTheme.headlineMedium),
            if (isVerified!) ...[
              SizedBox(width: ESizes.sm),
              Icon(IconsaxPlusBold.verify, color: Colors.blue),
            ]
            
          ],
        ),
        SizedBox(height: ESizes.spaceBtwItems),
                
        Divider(
          color: dark ? EColors.darkergrey : EColors.grey,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ECounterWidget(
              number: events, 
              subtitle: "Events"
            ),
            VerticalDividerWidget(
              color: dark ? EColors.darkergrey : EColors.grey,
            ),  
            
            GestureDetector(
              child: ECounterWidget(number: followers.length, subtitle: "Followers"),
              onTap: () {
                Get.to(
                  () => InterestedUsersScreen(
                    appBarTitle: "Followers",
                    users: followers,
                  )
                );
              },
            ),
            VerticalDividerWidget(
              color: dark ? EColors.darkergrey : EColors.grey,
            ),
                
            GestureDetector(
              child: ECounterWidget(number: following.length, subtitle: "Following"),
              onTap: () {
                Get.to(
                  () => InterestedUsersScreen(
                    appBarTitle: "Following",
                    users: following,
                  )
                );
              },
            ),
          ],
        ),
                
        Divider(
          color: dark ? EColors.darkergrey : EColors.grey,
        ),
      ],
    );
  }
}