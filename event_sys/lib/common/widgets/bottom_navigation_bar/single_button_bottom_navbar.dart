import 'package:flutter/material.dart';
import '../../../utils/constants/sizes.dart';

class ESingleButtonBottomNavigationBar extends StatelessWidget {
  const ESingleButtonBottomNavigationBar({
    super.key,
    required this.onPressed,
    required this.child,
  });

  final Widget child;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ESizes.defaultSpace,
        vertical: ESizes.sm,
      ),
      height: 80,
      child: ElevatedButton(
        style: ButtonStyle(
          padding: WidgetStateProperty.all(
            EdgeInsets.symmetric(
              vertical: ESizes.sm,
              horizontal: ESizes.defaultSpace * 2,
            ),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
            ),
          ),
        ),
        onPressed: onPressed,
        child: child,
      ),
    );
  }
}
