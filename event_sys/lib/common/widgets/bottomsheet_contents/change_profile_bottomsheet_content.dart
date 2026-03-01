import 'package:event_sys/controllers/user_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';

class EChangeProfilePictureBottomSheetContent extends StatelessWidget {
  const EChangeProfilePictureBottomSheetContent({
    this.isImageExists = false,
    super.key,
  });

  final bool isImageExists;

  @override
  Widget build(BuildContext context) {    

    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            ETexts.changeProfilePicture,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: ESizes.spaceBtwSections),
    
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!kIsWeb)
              ListTile(
                leading: Icon(Iconsax.camera, size: 24),
                title: Text(
                  "Take a photo",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                onTap: () {
                  Get.find<UserController>().pickProfilePicture(ImageSource.camera);
                  Get.back();
                }
              ),

              ListTile(
                leading: Icon(Iconsax.gallery_edit, size: 24),
                title: Text(
                  "Choose from gallery",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                onTap: () {
                  Get.find<UserController>().pickProfilePicture(ImageSource.gallery);
                  Get.back();
                }
              ),

              isImageExists ? ListTile(
                leading: Icon(Iconsax.gallery_remove, size: 24, color: Colors.red,),
                title: Text(
                  "delete profile picture",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.red),
                ),
                onTap: () {
                  Get.find<UserController>().deleteProfilePicture();
                  Get.back();
                }
              ) : SizedBox.shrink(),
            ],
          )
        ],
      ),
    );
  }
}