import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class ENotFoundWidget extends StatelessWidget {
  const ENotFoundWidget({
    this.message = 'Page Not Found',
    this.icon = Iconsax.warning_2,
    this.showActionButton = false,
    this.onPressed,
    super.key, 
    this.child,
  });

  final String message;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool showActionButton;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 100, color: EColors.primary),
          SizedBox(height: ESizes.spaceBtwItems / 2,),
          Text(message, style: Theme.of(context).textTheme.bodySmall,),
          SizedBox(height: ESizes.spaceBtwSections,),
          showActionButton ? ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: ESizes.sm, horizontal: ESizes.md),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(ESizes.buttonRadius),
              ),
            ),
            child: child
          ) : SizedBox.shrink()
        ],
      ),
    );
  }
}