import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class UserInfoContainer extends StatelessWidget {
  UserInfoContainer({
    super.key,
  });


  final UserController userController = Get.find();

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    userController.getMyDetails();

    return Obx(() {
      var user = userController.me.value!;
      return Container(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ESizes.defaultSpace),
          color: dark ? EColors.darkContainer : EColors.lightContainer,
        ),
        child: Column(
          children: [
            if (user.firstName.isNotEmpty && user.lastName.isNotEmpty)
              _buildInfoRow(context, "Full Name", "${user.firstName} ${user.lastName}"),
            if (user.gender.isNotEmpty)
              _buildInfoRow(context, "Gender", user.gender),
            // if (user.dateOfBirth.isNotEmpty)
            //   _buildInfoRow(context, "Date of Birth", user.dateOfBirth),
            if (user.phoneNumber.isNotEmpty)
              _buildInfoRow(context, "Phone Number", EFormatter.formatPhoneNumber(user.phoneNumber)),
            if (user.email.isNotEmpty)
              _buildInfoRow(context, "Email", user.email, isLast: true),
          ],
        ),
      );
    });
  }

  // move it OUTSIDE build method
  Widget _buildInfoRow(BuildContext context, String label, String value, {bool isLast = false}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            Text(value, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
        !isLast ? SizedBox(height: ESizes.spaceBtwItems) : SizedBox(),
      ],
    );
  }
}
