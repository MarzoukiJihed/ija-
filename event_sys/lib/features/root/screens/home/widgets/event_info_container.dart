import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_sys/features/root/screens/event/about_event.dart';
import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:marquee/marquee.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class EEventInfoContainer extends StatelessWidget {
  const EEventInfoContainer({
    super.key,
    this.width = 250,
    this.height = 190,
    required this.imageUrl, 
    required this.title, 
    required this.startDate, 
    required this.endDate, 
    required this.location,
    this.id,
  });

  final double width; 
  final double height;
  final String imageUrl;
  final String title;
  final String startDate;
  final String endDate;
  final String location;
  final int? id;

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

      return GestureDetector(
        onTap: () {
          Get.to(() => AboutEventScreen(eventId: id!,));
        },
        child: Container(
        padding: EdgeInsets.all(ESizes.defaultSpace/2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
          color: dark ? EColors.darkContainer : EColors.lightContainer,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                errorWidget: (context, url, error) => Icon(Iconsax.image),
                width: width,
                height: height,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
              )
            ),
            SizedBox(height: ESizes.spaceBtwItems),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: width,
                  child: Text(
                    title, 
                    style: Theme.of(context).textTheme.headlineSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: ESizes.spaceBtwItems / 2),
            Text(
              EFormatter.beautifiedDateFormat(startDate, newFormat: 'EEEE, dd MMM yyyy'), 
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: EColors.primary),
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: ESizes.spaceBtwItems / 2),
            SizedBox(
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Iconsax.location5, color: EColors.primary,),
                      SizedBox(width: 4),
                      SizedBox(
                        width: width - 80,
                        height: 20,
                        child: 

                        Marquee(
                          text: location,
                          style: Theme.of(context).textTheme.bodyLarge,
                          scrollAxis: Axis.horizontal,
                          blankSpace: 20.0,
                          velocity: 100.0,
                          accelerationDuration: const Duration(seconds: 2),
                          accelerationCurve: Curves.linear,
                          decelerationDuration: const Duration(seconds: 2),
                          decelerationCurve: Curves.linear,
                          pauseAfterRound: Duration(seconds: 1),
                          showFadingOnlyWhenScrolling: true,
                          fadingEdgeEndFraction: 0.1,
                          fadingEdgeStartFraction: 0.1,
                        )
                      ),
                    ],
                  ),
                  Icon(Iconsax.heart, color: EColors.primary),
                ],
              ),
            ),
        
          ],
          
        
        
        ),
        
            ),
      );
  }
}