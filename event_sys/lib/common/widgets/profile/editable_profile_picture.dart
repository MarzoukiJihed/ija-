import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../bottomsheet_contents/change_profile_bottomsheet_content.dart';


class EEditableProfilePicture extends StatelessWidget {
  const EEditableProfilePicture({
    this.imageUrl,
    this.isEditable = true,
    super.key,
  });

  final String? imageUrl;
  final bool? isEditable;

  
  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    return Center(

      /// i used the stack to overlay the edit icon on the image
      child: Stack(
        children: [
          GestureDetector(
            onTap: isEditable! ? () {
              EHelperFunctions.showBottomSheet(
                EChangeProfilePictureBottomSheetContent(
                  isImageExists: imageUrl != null && imageUrl!.isNotEmpty,
                ),
              );
            } : null,
            child: CircleAvatar(
              radius: 70,
              backgroundImage: (imageUrl != null && 
                imageUrl!.isNotEmpty

                ) ? CachedNetworkImageProvider(imageUrl!) as ImageProvider
                  : null,

              backgroundColor: (imageUrl != null &&
                imageUrl != ""
                 
                ) ? null 
                  : dark ? EColors.darkContainer : EColors.lightContainer,

              child: (imageUrl == null || 
                imageUrl == ""
                ) ? Icon(
                    size: 70, 
                    Iconsax.user,
                    color: dark ? EColors.darkergrey : EColors.grey,
                  ) : null,
            ),
          ),

          /// just to position the edit icon in the right place
          /// with 0 as the right and 24 as the top
          /// 
          isEditable! ? Positioned(
            width: 35,
            height: 35,
            right: 0,
            bottom: 10,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                // change the border color
                border: Border.all(
                  color: dark ? Colors.black : Colors.white,
                  width: 3,
                ),
                color: dark ? EColors.darkContainer : EColors.lightContainer,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Icon(Iconsax.edit_2, color: dark ? EColors.grey : EColors.darkergrey, size: 20)
            ),
          ) : SizedBox.shrink()
        ],
      ),
    );
  }
}

