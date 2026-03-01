import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/helpers/helper_functions.dart';

class EFormDivider extends StatelessWidget {
  const EFormDivider({
    super.key,
    required this.dividerText
  });

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Flexible(
          child: Divider(
            color: dark ? EColors.darkergrey : EColors.grey, 
            thickness: 0.5, indent: 10, endIndent: 5,
          ),
        ),

        Text(dividerText.capitalize!, style: Theme.of(context).textTheme.labelMedium),
        
        Flexible(
          child: Divider(
            color: dark ? EColors.darkergrey : EColors.grey, 
            thickness: 0.5, indent: 5, endIndent: 10,
          ),
        ),
      
      ],
    );
  }
}