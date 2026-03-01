import 'package:intl/intl.dart';

class EFormatter {

  static DateTime? parseDate(String dateString) {
    try {
      if (dateString.isEmpty) return null;
      final format = DateFormat('dd-MM-yyyy');
      return format.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  static String beautifiedDateFormat(String dateString, {String newFormat = 'dd-MM-yyyy'}) {
    try {
      if (dateString.isEmpty) return dateString;
      final format = DateFormat('yyyy-MM-dd');
      final date = format.parse(dateString);
      return DateFormat(newFormat).format(date); // Customize the format as needed
    } catch (e) {
      return dateString;
    }
  }

  // calculate  the difference between two dates
  static int calculateDateDifference(String? date1, String? date2) {

    final DateFormat format = DateFormat('dd-MM-yyyy');
    DateTime? start = date1 != null ? format.parse(date1) : null;
    DateTime? end = date2 != null ? format.parse(date2) : null;
    Duration? delayDuration;
    if (start != null && end != null) {
      delayDuration = end.difference(start);
    }
    return delayDuration != null ? delayDuration.inDays : 0;
  }

  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MM-yyyy').format(date);
  }

  static String formatTime(DateTime? time) {
    time ??= DateTime.now();
    return DateFormat('hh:mm a').format(time); // customize the format as needed
  }

  static String formatPhoneNumber(String phoneNumber) {
    // TN format: 12 345 678
    if (phoneNumber.length == 8) {
      return '+216 ${phoneNumber.substring(0, 2)} ${phoneNumber.substring(2, 5)} ${phoneNumber.substring(5)}';
    }
    return phoneNumber;
  }

  // from 123456.789 to 123,456.79 DT  
  static String formatCurrency(double number, {int decimalDigits = 0}) => NumberFormat.currency(locale: 'fr_TN', symbol: 'DT', decimalDigits: decimalDigits).format(number);

  static String formatPhoneNumberHidden(String phoneNumber) {
    if (phoneNumber.length == 8) {
      return '+216 ******${phoneNumber.substring(6)}';
    }
    return phoneNumber;
  }

  static String formatEmailHidden(String email) {
    var parts = email.split('@');
    if (parts.length != 2) return email;
    var username = parts[0];
    var domain = parts[1];
    if (username.length > 2) {
      username = username.substring(0, 2) + '*' * 3 + username[username.length - 1];
    } else {
      username = '*' * username.length;
    }
    return '$username@$domain';
  }

  static String formatCreditCardNumber(String number) {
    if (number.length == 16) {
      return '•••• •••• •••• ${number.substring(12)}';
    }
    return number;
  }
}