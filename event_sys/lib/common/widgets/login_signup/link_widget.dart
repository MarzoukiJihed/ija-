import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';

class ELink extends StatelessWidget {
  const ELink({
    super.key, 
    this.message, 
    this.linkText,
    this.onTap,
  });

  final String? message;
  final String? linkText;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message!),
          GestureDetector(
            onTap: onTap,
            child: Text(
              linkText!,
              style: TextStyle(
                decorationColor: EColors.primary,
                color: EColors.primary,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.solid,
              ),
            ),
          )
        ],
      ),
    );
  }
}