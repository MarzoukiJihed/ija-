
import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
//import 'package:url_launcher/url_launcher.dart';
//import 'package:url_launcher/url_launcher_string.dart';

class EDeviceUtils {
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  /// Sets the status bar color to the provided [color].
  ///
  /// This method uses the `SystemChrome.setSystemUIOverlayStyle` method to change the
  /// status bar color. It is typically used to customize the appearance of the
  /// status bar in the application.
  ///
  /// Example usage:
  /// 
  /// EDeviceUtils.getStatusBarColor(Colors.blue);
  /// 
  static Future<void> getStatusBarColor(Color color) async {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: color),
    );
  }

  /// Checks if the current device orientation is in landscape mode.
  static bool isLandscapeOrientation(BuildContext context) {
    final viewInsets = View.of(context).viewInsets;
    return viewInsets.bottom == 0;
  }

  /// Checks if the current device orientation is in portrait mode.
  static bool isPortraitOrientation(BuildContext context) {
    final viewInsets = View.of(context).viewInsets;
    return viewInsets.bottom != 0;
  }

  /// Sets the system UI mode to either immersive sticky or edge-to-edge mode.
  ///
  /// When [enable] is true, the system UI mode is set to immersive sticky, which
  /// hides the system UI elements (status bar, navigation bar, etc.) and makes
  /// the app take up the full screen. When [enable] is false, the system UI mode
  /// is set to edge-to-edge, which shows the system UI elements.
  static void setFullScreen(bool enable) {
    SystemChrome.setEnabledSystemUIMode(enable ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge);
  }

  /// Returns the width of the current screen in logical pixels.
  static double getScreenWidth() {
    return MediaQuery.of(Get.context!).size.width;
  }

  /// Returns the height of the current screen in logical pixels.
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }


  /// Returns the device's pixel ratio.
  ///
  /// The pixel ratio is the ratio between the physical pixels and the logical pixels
  /// on the device's screen. This value is used to scale UI elements to match the
  /// device's pixel density, ensuring that the UI appears sharp and consistent
  /// across devices with different screen resolutions.
  static double getPixelRatio() {
    return MediaQuery.of(Get.context!).devicePixelRatio;
  }

  /// Returns the height of the device's status bar in logical pixels.
  static double getStatusBarHeight() {
    return MediaQuery.of(Get.context!).padding.top;
  }

  /// Returns the height of the bottom navigation bar in logical pixels.
  static double getBottomNavigationBarHeight() {
    return kBottomNavigationBarHeight;
  }
  
  //// Returns the height of the device's app bar in logical pixels.
  static double getAppBarHeight() {
    return kToolbarHeight;
  }

  /// Returns the height of the device's keyboard in logical pixels.
  static double getKeyboardHeight() {
    final viewInsets = View.of(Get.context!).viewInsets;
    return viewInsets.bottom;
  }


  /// Returns whether the keyboard is currently visible on the screen.
  ///
  /// This method checks the view insets of the current context to determine if the
  /// bottom inset is greater than 0, which indicates that the keyboard is visible.
  /// This can be useful for adjusting the layout or behavior of the app when the
  /// keyboard is shown or hidden.
  static Future<bool> isKeyBoardVisible() async {
    final viewInsets = View.of(Get.context!).viewInsets;
    return viewInsets.bottom > 0;
  }

  /// Returns whether the current platform is a physical device (Android or iOS).
  ///
  /// This method checks the [defaultTargetPlatform] to determine if the current
  /// platform is either Android or iOS, which indicates that the app is running
  /// on a physical device rather than an emulator or simulator.
  ///
  /// This can be useful for implementing platform-specific functionality or
  /// adjusting the app's behavior based on whether it is running on a physical
  /// device or not.
  static Future<bool> isPhysicalDevice() async {
    return defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS;
  }

  /// vibrate the device for the specified duration.
  static void vibrate(Duration duration) {
    HapticFeedback.vibrate();
    Future.delayed(duration, () => HapticFeedback.vibrate());
  }

  static void copyToClipboard(String text) {
    FlutterClipboard.copy(text).then((_) {
      Fluttertoast.showToast(msg: "Copied to clipboard!");
    });
  }

  static Future<void> setPreferredOrientations(List<DeviceOrientation> orientations) async {
    await SystemChrome.setPreferredOrientations(orientations);
  }

  static void hideStatusBar() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
  }

  static void showStatusBar() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
  }

  /// Checks if the device has an internet connection.
  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('www.google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  ///
  static bool isAndroid() {
    return Platform.isAndroid;
  }

  /// 
  static bool isIOS() {
    return Platform.isIOS;
  }

  //static void launchUrl(String url) async {
  //  if (await canLaunchUrlString(url)) {
  //    await launchUrlString(url);
  //  } else {
  //    throw 'Could not launch $url';
  //  }
  //}
}