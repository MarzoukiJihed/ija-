import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ESearchController extends GetxController {

  static SearchController get instance => Get.find();  
  final searchFieldController = TextEditingController();
  var searchInput = ''.obs;
  var isSelect = false.obs;

  void clearSearch() {
    searchInput.value = '';
    searchFieldController.clear();
  }
}