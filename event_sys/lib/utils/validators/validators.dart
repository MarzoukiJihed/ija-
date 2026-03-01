
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:get/get.dart';

class EValidator{

  static String? validateField(String? value){
    if(value == null || value.isEmpty){
      return ETexts.requiredField;
    }

    return null;
  }
  
  static String? validateEmail(String? value){
    if(value == null || value.isEmpty){
      return ETexts.requiredEmail;
    }

    
    if(!GetUtils.isEmail(value)){
      return ETexts.invalidEmail;
    }

    return null;
  }

  static String? validatePassword(String? value){
    if(value == null || value.isEmpty){
      return ETexts.requiredPassword;
    }

    if (!GetUtils.isLengthGreaterOrEqual(value, 8)) {
      return "Password must be at least 8 characters long";
    }

    if (!GetUtils.hasMatch(value, r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$')) {
      return ETexts.nonStrongPassword;
    }
    return null;
  }

  static String? validateCardNumber(String? value) {
    if (value == null || value.isEmpty) {
      return ETexts.requiredCardNumber;
    }

    if (!GetUtils.isLengthEqualTo(value, 19)) {
      return ETexts.cardNumberLength;
    }

    if (!GetUtils.isNumericOnly(value.replaceAll(" ", ""))) {
      return ETexts.invalidCardNumber;
      
    }
    // Implement card number validation logic here
    return null;
  }

  static String? validateExpiryDate(String? value) {

    if (value == null || value.isEmpty) {
      return ETexts.requiredExpiryDate;
    }

    if (!GetUtils.isLengthEqualTo(value, 5)) {
      return ETexts.invalidExpiryDate;
    }

    // Implement expiry date validation logic here (e.g., MM/YY format)
    final RegExp regex = RegExp(r'^(0[1-9]|1[0-2])\/?([0-9]{2})$');
    final month = DateTime.now().month;
    final year = DateTime.now().year % 100; // Get last two digits of the year
    final inputMonth = int.parse(value.substring(0, value.indexOf("/")));
    final inputYear = int.parse(value.substring(value.indexOf("/") + 1));

    if (!regex.hasMatch(value)) {
      return ETexts.invalidExpiryDate;
    }

    if (inputMonth < month || (inputMonth == month && inputYear < year)) {
      return ETexts.expiredCard;
    }

    if (inputMonth == 0 || inputYear == 0) {
      return ETexts.invalidExpiryDate;
    }

    if (inputMonth.isNegative || inputYear.isNegative) {
      return ETexts.invalidExpiryDate;
    }

    if (inputMonth > 12 || inputYear > 99) {
      return ETexts.invalidExpiryDate;
      
    }

    return null;
  }

  static String? validateCvv(String? value) {
    if (value == null || value.isEmpty) {
      return ETexts.requiredCvv;
    }

    if (!GetUtils.isLengthEqualTo(value, 3)) {
      return ETexts.invalidCvv;
    }

    if (!GetUtils.isNumericOnly(value)) {
      return ETexts.invalidCvv;
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String? password){
    if(value == null || value.isEmpty){
      return "Confirm password is required";
    }

    if(value != password){
      return ETexts.passwordMismatch;
    }

    return null;
  }


  static String? validatePhoneNumber(String? value){
    if(value == null || value.isEmpty){
      return "Phone number is required";
    }

    if(!GetUtils.isPhoneNumber(value)){
      return "Invalid phone number";
    }

    return null;
  }

  // Add other validators as needed for some specific use case
}