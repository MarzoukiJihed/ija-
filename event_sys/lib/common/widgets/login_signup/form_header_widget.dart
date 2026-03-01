import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/image_strings.dart';

class EFormHeading extends StatelessWidget {
  const EFormHeading({
    super.key,
    required this.title,
  });

  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          EImages.logo,
          width: 110,
        ),
        SizedBox(height: ESizes.spaceBtwSections),
        Text(
          title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}