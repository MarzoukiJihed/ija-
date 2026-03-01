import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EEventInfoGridTile extends StatelessWidget {
  const EEventInfoGridTile({
    super.key, 
    required this.imageUrl, 
    required this.title, 
    required this.date, 
    required this.time, 
    required this.location,
  });

  final String imageUrl, title;
  final String date, time;
  final String location;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Container(
      height: 200,
      padding: EdgeInsets.all(ESizes.defaultSpace / 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
        color: dark ? EColors.darkContainer : EColors.lightContainer,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20), // Adjust roundness
              image: DecorationImage(
                image: CachedNetworkImageProvider(
                  imageUrl, // Replace with your actual image URL
                ),
                fit: BoxFit.cover, // Ensures image fits within rounded edges
              ),
            ),
          ),
          SizedBox(height: ESizes.spaceBtwItems / 2),
          Text(
            title, 
            style: Theme.of(context).textTheme.titleLarge,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: ESizes.spaceBtwItems / 2),
          Text(
            "$date , $time", 
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: EColors.primary),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: ESizes.spaceBtwItems / 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Iconsax.location5, color: EColors.primary, size: 20,),
              SizedBox(width: ESizes.sm / 2),
              Expanded(
                child: Text(
                  location,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Iconsax.heart, color: EColors.primary, size: 20,),
            ],
          )
        ],
      ),
    );
  }
}

/**/