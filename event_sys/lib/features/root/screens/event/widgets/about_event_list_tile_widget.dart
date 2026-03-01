import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class AboutEventListTile extends StatelessWidget {
  const AboutEventListTile({
    super.key,
    required this.dark,
    this.showActionButton = false,
    required this.icon, 
    required this.buttonIcon, 
    required this.title, 
    required this.subtitle,
    required this.buttonText,
  });

  final bool dark, showActionButton;
  final IconData icon, buttonIcon;
  final String title, subtitle;
  final String buttonText;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ESizes.sm / 2),
      decoration: BoxDecoration(
        color:Colors.transparent
        
        
      ),
      child: 
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: dark ? EColors.white : EColors.black,),
          SizedBox(width: ESizes.spaceBtwItems),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: ESizes.spaceBtwItems / 2),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              SizedBox(height: ESizes.spaceBtwItems / 2),
              if (showActionButton) ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: ESizes.sm, horizontal: ESizes.md),
                  backgroundColor: EColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(ESizes.buttonRadius),
                  ),
                ),
                
                child: Row(
                  children: [
                    Icon(buttonIcon, color: EColors.white,),
                    SizedBox(width: ESizes.sm),
                    Text(buttonText),
                  ],
                ),
              ),
            
            ],
            
          )
          
        ],
      ),
    );
  }
}