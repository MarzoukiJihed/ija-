import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/helpers/helper_functions.dart';

class EUserProfileImageHandlerWidget extends StatelessWidget {
  const EUserProfileImageHandlerWidget({
    super.key,
    this.imageUrl,
    this.radius = 35,
  });

  final String? imageUrl;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return CircleAvatar(
      radius: radius,
      backgroundImage: imageUrl != null && imageUrl!.isNotEmpty
        ? CachedNetworkImageProvider(imageUrl!) as ImageProvider
        : null,
                          
      backgroundColor: imageUrl != null && imageUrl!.isNotEmpty
        ? null : dark ? EColors.darkContainer  : EColors.lightContainer ,
                          
      child: imageUrl == null || imageUrl!.isEmpty
        ? Icon(
            Iconsax.user,
            color: dark ? EColors.darkergrey : EColors.grey,
          )
        : null,
    );
  }
}