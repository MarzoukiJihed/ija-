import 'package:get/get.dart';

import '../../../../utils/formatters/formatter.dart';

class SendCodeController extends GetxController {
  // Reactive variable to track the selected option
  var selectedOption = "".obs;
  var contact = "jemeiwissem@gmail.com".obs;

  void selectOption(String option) {
    selectedOption.value = option;
  }

  void setContact(String contact) {
    if (selectedOption.value == "sms") {
      // Format the phone number
      this.contact.value = EFormatter.formatPhoneNumberHidden(contact);
    } else if (selectedOption.value == "email") {
      // Format the email
      this.contact.value = EFormatter.formatEmailHidden(contact);
    }
  }
}
