import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class PasswordVisibilityController extends GetxController {
  final Rx<IconData> passwordStatusIcon = Iconsax.eye_slash.obs; // Observable boolean to toggle the icon
  final RxBool isPasswordVisible = true.obs;
  void togglePasswordVisibility() {
    if (passwordStatusIcon.value == Iconsax.eye_slash) {
      passwordStatusIcon.value = Iconsax.eye;
      isPasswordVisible.value = false;
    } else {
      passwordStatusIcon.value = Iconsax.eye_slash;
      isPasswordVisible.value = true;
    }  // Toggle the icon state
  }
}