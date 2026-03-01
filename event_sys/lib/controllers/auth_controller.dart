
import 'package:event_sys/features/auth/screens/login/login.dart';
import 'package:event_sys/features/auth/screens/password_configuration/otp_verification/otp_verification.dart';
import 'package:event_sys/navigation_menu.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../services/auth_service.dart';

class AuthController extends GetxController {
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  final AuthService authService = AuthService();
  
  var isLoading = false.obs;
  var isLoggedIn = false.obs;
  var token = ''.obs;

  Future<void> register(String firstName, String lastName, String email, String password, String confirmPassword) async {
    isLoading.value = true;
    var response = await authService.register(firstName, lastName, email, password, confirmPassword);
    switch (response) {
      case 202: Get.to(() => OTPVerificationScreen());
        break;
      case 409: Get.snackbar('Error', 'Email already exists');
        break;
      default:
    }
    isLoading.value = false;
  }

  Future<void> login(String email, String password) async {
    isLoading(true);
    try {
      final response = await authService.login(email, password);

      if (response == "User is not activated") {
        Get.to(() => OTPVerificationScreen());
      } else if (response == "Invalid email or password") {
        Get.snackbar(
          'Error', 'Invalid email or password',
          backgroundColor: EColors.error,
          snackPosition: SnackPosition.TOP,
          mainButton: TextButton(
            onPressed: () => Get.back(),
            child: Text("Dismiss", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: EColors.white),), 
          )
        );
      } else {
        token.value = response;
        isLoggedIn(true);
        Get.offAll(() => ENavigationMenu());
      }
    } finally {
      isLoading(false);
    }
  }
  Future<void> activateAccount(String token) async {
    isLoading(true);
    try {
      bool response = await authService.activateAccount(token);
      if (response) {
        Get.snackbar('Success', 'Account activated successfully');
        Get.offAll(() => LoginScreen());
      } else {
        Get.snackbar('Error', 'Failed to activate account');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to activate account');
    } finally {
      isLoading(false);
    }
  }

  Future<void> logout() async {
    await authService.logout();
    token.value = '';
    isLoggedIn(false);
    Get.offAll(() => LoginScreen());
  }

  Future<void> checkLoginStatus() async {
    try {
      String? storedToken = await storage.read(key: 'jwt_token');
      if (storedToken != null) {
        token.value = storedToken;
        isLoggedIn(true);
        // Use offAll to prevent going back to login screen
        Get.offAll(() => ENavigationMenu());
      } else {
        isLoggedIn(false);
        // Use offAll if you want to clear any existing routes
        Get.offAll(() => LoginScreen());
      }
    } catch (e) {
      isLoggedIn(false);
      Get.offAll(() => LoginScreen());
    }
  }

  @override
  void onInit() {
    checkLoginStatus();
    super.onInit();
  }
}
