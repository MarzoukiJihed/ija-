import 'package:flutter/material.dart';

import '../../../utils/constants/image_strings.dart';

class ESocialButtons extends StatelessWidget {
  const ESocialButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        
        Expanded(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 50),
            ),
            onPressed: () {}, 
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(EImages.google, width: 20),
                const SizedBox(width: 10),
                const Text('Google'),
              ],
            ),
          ),
        )
      ],
    );
  }
}