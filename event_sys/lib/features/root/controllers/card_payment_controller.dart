import 'package:get/get.dart';

class CardPaymentController extends GetxController{

  var selectedValue = 0.obs;

  void updateSelectedValue(int value) {
    selectedValue.value = value;
  }
}