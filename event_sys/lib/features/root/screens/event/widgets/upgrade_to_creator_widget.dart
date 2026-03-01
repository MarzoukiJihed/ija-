import 'package:flutter/material.dart';

import '../../../../../controllers/upgrade_to_creator_controller.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import 'send_request_bottom_sheet_widget.dart';

class EUpgradeToCreatorWidget extends StatelessWidget {
  const EUpgradeToCreatorWidget({
    super.key,
    required this.upgradeToCreatorController,
  });

  final UpgradeToCreatorController upgradeToCreatorController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(ESizes.defaultSpace),
      child: Column(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  EImages.upgradeToCreatorLight,
                  width: EHelperFunctions.screenWidth() * 0.6,
                ),
              ),
          
              Text(
                ETexts.upgradeToCreatorTitle,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center
              ),
              SizedBox(height: ESizes.spaceBtwItems,),
              Text(
                ETexts.upgradeToCreatorSubtitle,                      
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ESizes.spaceBtwSections,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(ESizes.borderRadiusMd),
                    ),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: ESizes.sm,
                    vertical: ESizes.sm,
                  )
                ),
                onPressed: () => {
                  EHelperFunctions.showBottomSheet(
                    ESendRequestBottomSheetContent(upgradeToCreatorController: upgradeToCreatorController)
                  )
                },
                child: Text(ETexts.upgradeToCreator),
              )
          
            ],
          ),
        ],
      ),
    );
  }
}