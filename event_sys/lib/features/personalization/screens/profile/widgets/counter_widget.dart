
import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';

class ECounterWidget extends StatelessWidget {
  const ECounterWidget({
    super.key, 
    required this.number, 
    required this.subtitle,
  });


  final int number;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: ESizes.defaultSpace / 4, vertical: ESizes.defaultSpace),
      child: Column(
        children: [
          Text(number.toString(), style: Theme.of(context).textTheme.headlineMedium),
          Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}