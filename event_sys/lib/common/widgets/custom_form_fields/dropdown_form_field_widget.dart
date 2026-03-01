import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import '../../../controllers/event_controller.dart';
import '../../../utils/constants/colors.dart';


class EDropDownButtonFormField extends StatelessWidget {
  const EDropDownButtonFormField({    super.key,
    required this.items,
    required this.hintText,
    this.showIcon = false,
    this.controller,
    this.onChanged,
    this.value,
    this.icon,
    this.hintStyle 
  });

  final List<String> items;
  final String hintText;
  final bool showIcon;
  final EventController? controller;
  final Function(String?)? onChanged;
  final String? value;
  final Widget? icon;
  final TextStyle? hintStyle;
  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return DropdownButtonFormField<String>(
      
      dropdownColor: dark ? EColors.darkContainer : EColors.lightContainer,
      menuMaxHeight: 200,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: hintStyle,
        prefixIcon: showIcon ? icon : null,
      ),
      value: value,
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}