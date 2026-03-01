import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';

class EOptionsTile extends StatelessWidget {
  const EOptionsTile({
    super.key, 
    required this.title, 
    required this.subtitle, 
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    Color borderColor = 

    isSelected ? EColors.primary : 
      dark ? EColors.darkContainer : Colors.grey.shade200;

    double borderWidth = isSelected ? 2 : 1;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 100,
        padding: EdgeInsets.symmetric(horizontal: ESizes.lg),
        decoration: BoxDecoration(
          border: Border.all(
            width: borderWidth,
            color: borderColor,
          ),
          borderRadius: BorderRadius.circular(ESizes.cardRadiusLg * 2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: dark ? const Color.fromARGB(255, 143, 63, 255).withAlpha(70) : EColors.primary.withAlpha(25),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Icon(
                size: 35,
                icon,
                color: EColors.primary,
              ),
            ),
            SizedBox(width: ESizes.spaceBtwItems * 2),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: ESizes.spaceBtwItems/3),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}