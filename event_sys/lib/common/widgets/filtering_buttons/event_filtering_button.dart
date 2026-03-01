import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../features/root/controllers/filter_buttons_controller.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class EFilteringButtons extends StatelessWidget {
  const EFilteringButtons({
    super.key,
    required this.filters,
    required this.controller,
  });

  final List<String> filters;
  final FilterButtonsController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          return Obx(() => OutlinedButton(
            onPressed: () {
              controller.updateSelection(index);
            },
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: ESizes.md, vertical: ESizes.sm),
              backgroundColor: controller.selectedIndex == index ? EColors.primary : Colors.transparent,
              side: BorderSide(width: 1.5, color: EColors.primary),
            ),
            child: Text(
              filters[index],
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: controller.selectedIndex == index ? Colors.white : EColors.primary
              ),
            ),
          )); 
        },
      ),
    );
  }
}