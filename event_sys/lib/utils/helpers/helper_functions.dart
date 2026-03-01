
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:intl/intl.dart';

class EHelperFunctions {

  /// Shows a snack bar with the provided message.
  ///
  /// This is a helper function that displays a snack bar with the given message.
  /// The snack bar is displayed at the bottom of the screen and automatically
  /// dismisses after a short duration.
  ///
  /// Parameters:
  /// - `message`: The message to display in the snack bar.
  static void showSnackBar(String message) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  static Future<void> showBottomSheet(Widget child, {bool isScrollController = false}) async {
    showModalBottomSheet(
      context: Get.context!,
      isScrollControlled: isScrollController,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: child,
        );
      },
    );
  }

  /// Shows an alert dialog with the provided title and message.
  ///
  /// This is a helper function that displays an alert dialog with the given title
  /// and message. The dialog is displayed centered on the screen and includes a
  /// single "OK" button that dismisses the dialog.
  ///
  /// Parameters:
  /// - `title`: The title of the alert dialog.
  /// - `message`: The message to display in the alert dialog.
  static void showAlert(String title, String message) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      }
    );
  }

  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  static truncateText(String text, int maxLength) {
    if (text.length > maxLength) {
      return '${text.substring(0, maxLength)}...';
    } else {
      return text;
    }
  }

  /// Returns whether the device is in dark mode.
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
  
  static Size screenSize() {
    return MediaQuery.of(Get.context!).size;
  }

  /// Returns the screen width.
  static double screenWidth() {
    return MediaQuery.of(Get.context!).size.width;
  }
 
 /// Returns the screen height.
  static double screenHeight() {
    return MediaQuery.of(Get.context!).size.height;
  }
  
  /// Returns a formatted date string for the given [date] using the specified [format].
  ///
  /// The default format is 'dd MMM yyyy'.
  static String getFormattedDate(DateTime date, {String format = 'dd MMM yyyy'}) {
    return DateFormat(format).format(date);
  }
  
  /// Returns a list without duplicate elements
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  static IconData getCategoryIcon(String category) {
    category = category.toLowerCase();
    if (category.contains('music')) return IconsaxPlusLinear.music;
    if (category.contains('sport')) return IconsaxPlusLinear.weight_1;
    if (category.contains('tech') || category.contains('it')) return IconsaxPlusLinear.code_1;
    if (category.contains('food') || category.contains('drink')) return IconsaxPlusLinear.cake;    
    if (category.contains('art') || category.contains('design')) return IconsaxPlusLinear.bezier;
    if (category.contains('health')) return IconsaxPlusLinear.health;
    if (category.contains('travel')) return IconsaxPlusLinear.airplane;
    if (category.contains('business')) return IconsaxPlusLinear.briefcase;
    if (category.contains('education')) return IconsaxPlusLinear.book;
    // default/fallback icon
    return IconsaxPlusLinear.tag_2;
  }

  static Color getRandomColor(String key) {
  final colors = [
      const Color.fromRGBO(126, 40, 245, 1),   // Deep Purple
      const Color.fromRGBO(111, 66, 193, 1),   // Grape
      const Color.fromRGBO(157, 58, 255, 1),   // Vivid Purple
      const Color.fromRGBO(88, 101, 242, 1),   // Discord Blue
      const Color.fromRGBO(255, 99, 132, 1),   // Strawberry Red
      const Color.fromRGBO(255, 159, 64, 1),   // Orange
      const Color.fromRGBO(75, 192, 192, 1),   // Aqua
      const Color.fromRGBO(54, 162, 235, 1),   // Blue
      const Color.fromRGBO(153, 102, 255, 1),  // Soft Lavender
      const Color.fromRGBO(201, 203, 207, 1),  // Light Grey
  ];
  return colors[key.hashCode % colors.length];
}

  static Color getNotificationTopicColor(String topic) {
    switch (topic) {
      case 'New Event':
        return Colors.blue;
      case 'Event Update':
        return Colors.green;
      case 'Event Reminder':
        return Colors.orange;
      case 'Event Cancellation':
        return Colors.red;
      case 'Event Invitation':
        return Colors.purple;
      case 'New Participation':
        return Colors.teal;
      case 'Request Accepted':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  static IconData getNotificationIcon(String topic) {
    switch (topic) {
      case 'New Event':
        return IconsaxPlusLinear.calendar_1;
      case 'Event Update':
        return IconsaxPlusLinear.refresh_circle;
      case 'Event Reminder':
        return IconsaxPlusLinear.notification;
      case 'Event Cancellation':
        return IconsaxPlusLinear.trash;
      case 'Event Invitation':
        return IconsaxPlusLinear.add_square;
      case 'New Participation':
        return IconsaxPlusBold.people;
      case 'Request Accepted':
        return IconsaxPlusBold.profile_tick;
      default:
        return IconsaxPlusLinear.notification;
    }
  }

}