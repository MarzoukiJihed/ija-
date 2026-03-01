import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/constants/text_strings.dart';
import '../../../../controllers/dynamic_ui/password_visibility_controller.dart';
import '../../../../../../controllers/event_controller.dart';

class ResetPasswordFormWidget extends StatelessWidget {
  const ResetPasswordFormWidget({
    super.key,
    required this.visibilityController,
    required this.eventController,
  });

  final PasswordVisibilityController visibilityController;
  final EventController eventController;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          Obx(() => TextFormField(
              keyboardType: TextInputType.visiblePassword,
              obscureText: visibilityController.isPasswordVisible.value,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.lock),
                suffixIcon:  GestureDetector(
                  child: Icon(visibilityController.passwordStatusIcon.value),
                  onTap: () => visibilityController.togglePasswordVisibility(),
                ),
                hintText: ETexts.newPassword,
              ),
              onChanged: (value) => eventController.input.value = value,
            ),
          ),
          SizedBox(height: ESizes.spaceBtwInputFields),
              
            
          Obx(() => TextFormField(
              keyboardType: TextInputType.visiblePassword,
              obscureText: visibilityController.isPasswordVisible.value,
              decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.lock),
              hintText: ETexts.retypePassword,
              ),
            ),
          ),
        ],
      ),
    );
  }
}