import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../controllers/event_controller.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EPhotosPickerWidget extends StatelessWidget {
  const EPhotosPickerWidget({
    super.key, 
    required this.eventController,
  });

  final EventController eventController;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        eventController.pickImages();
      },
      onLongPress: () {
        HapticFeedback.vibrate();
        eventController.images.isNotEmpty ? 
        EHelperFunctions.showBottomSheet(
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Do you really want to delete these photos?",
                style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: ESizes.spaceBtwSections),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            vertical: ESizes.md,
                          )
                        ),
                        onPressed: () {
                          eventController.images.clear();
                          Get.back();
                        },
                        child: Text("Yes"),
                      ),
                    ),
                    SizedBox(width: ESizes.spaceBtwItems),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: Text("No"),
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ) : null;
      },
      child: Obx(
        () => Column(
          children: [
            eventController.images.isNotEmpty ? SizedBox(
              width: double.infinity,
              height: 250,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                child:  Image.memory(eventController.images.first, fit: BoxFit.cover,),
              )
            ) : DottedBorder(
              color: EColors.primary,
              borderType: BorderType.RRect, // Rounded rectangle
              radius: Radius.circular(ESizes.borderRadiusLg),
              strokeWidth: 2,
              dashPattern: [8,6],
              child: Container(
                width: double.infinity,
                height: 250,
              
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                  color: EColors.primary.withAlpha(10),
                ),
              
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Iconsax.add, size: 50, color: EColors.primary),
                    Text(ETexts.addCoverPhoto, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: EColors.primary),)
                  ],
                ),
              ),
            ),
            SizedBox(height: ESizes.spaceBtwItems),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (int i = 1; i < 5; i++) // Loop from 1 to 4 for four slots
                  if (i < eventController.images.length) // Ensure index exists in the list
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                          child: Image.memory(
                            eventController.images[i],
                            width: EHelperFunctions.screenWidth() * 0.2,
                            height: EHelperFunctions.screenWidth() * 0.2,
                            fit: BoxFit.fill,
                          ),
                        ),
                        if(i == 4 && eventController.images.length > 5)
                        Container(
                          width: EHelperFunctions.screenWidth() * 0.2,
                          height: EHelperFunctions.screenWidth() * 0.2,
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(50),
                            borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                          ),
                          child: Center(
                            child: Text(
                              "+${eventController.images.length - 5}",
                              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ] 
                    )
                    
                  else
                    DottedBorder(
                      color: EColors.primary,
                      borderType: BorderType.RRect, // Rounded rectangle
                      radius: Radius.circular(12),
                      strokeWidth: 2,
                      dashPattern: [8, 6],
                      child: Container(
                        width: EHelperFunctions.screenWidth() * 0.2,
                        height: EHelperFunctions.screenWidth() * 0.2,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                          color: EColors.primary.withAlpha(10),
                        ),
                        child: Center(
                          child: Icon(Iconsax.add, color: EColors.primary, size: 30),
                        ),
                      ),
                    ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


