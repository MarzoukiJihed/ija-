import 'package:get/get.dart';

class TogglingController extends GetxController {
  final isChecked = false.obs;

  // switches
  final newFollowerNotifications = false.obs;
  final eventNotifications = false.obs;
  final eventReminderNotifications = false.obs;

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  void toggleSwitch(RxBool switchValue) {
    switchValue.value = !switchValue.value;
  }
}