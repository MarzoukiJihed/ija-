
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class FilterButtonsController extends GetxController {
  final _selectedIndex = 0.obs;
  final _backgroundColor = Colors.white.obs;
  final _textColor = Colors.black.obs;

  int get selectedIndex => _selectedIndex.value;
  Color get backgroundColor => _backgroundColor.value;
  Color get textColor => _textColor.value;

  void updateSelection(int index) {
    _selectedIndex.value = index;
    if (index == _selectedIndex.value) {
      _backgroundColor.value = Colors.blue;
      _textColor.value = Colors.white;
    } else {
      _backgroundColor.value = Colors.white;
      _textColor.value = Colors.black;
    }
  }
}
