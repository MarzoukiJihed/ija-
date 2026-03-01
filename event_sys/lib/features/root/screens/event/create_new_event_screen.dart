import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/controllers/upgrade_to_creator_controller.dart';
import 'package:event_sys/navigation_menu.dart';
import 'package:event_sys/utils/constants/image_strings.dart';
import '../../../../controllers/user_controller.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../controllers/event_controller.dart';
import '../../../../utils/helpers/helper_functions.dart';
import 'widgets/create_new_event_form_widget.dart';
import 'widgets/upgrade_to_creator_widget.dart';

class CreateNewEventScreen extends StatelessWidget {
  const CreateNewEventScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final EventController eventController = Get.find();
    final UserController userController = Get.find();
    final upgradeToCreatorController = Get.put(UpgradeToCreatorController());

    return Obx(() => Scaffold(
        appBar: EAppBar(
          title: Text(ETexts.createEvent),
          actions: [
            userController.me.value!.roles.contains("CREATOR") ? ElevatedButton(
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
              onPressed: eventController.checkFields() ? () async{
                var success = await eventController.createEvent();
                if (success) {
                  Get.snackbar(
                    "Success",
                    "Event created successfully",
                    snackPosition: SnackPosition.BOTTOM,
                    colorText: Colors.white,
                    backgroundColor: Colors.green,
                    icon: const Icon(Icons.check, color: Colors.white),
                  );
                  Get.find<NavigationController>().selectedIndex.value = 0; // Navigate to home screen after creating event
                }
              } : null,
              child: eventController.isLoading.value ? SizedBox(
                height: 15,
                width: 15,
                child: CircularProgressIndicator(
                  color: EColors.white,
                  strokeWidth: 2,
                ),
              ) : const Text(ETexts.post),
            ) : SizedBox(),
          ],
        ),
      
        body: SingleChildScrollView(
          child: Column(
            children: [
      
              // only creator can create event
              if (userController.me.value!.roles.contains("CREATOR")) ...[
                ECreateEventFormWidget(),
              ] else if (upgradeToCreatorController.isWaiting.value) ...[
                EWaitingWidget()
              ]
      
              // if not creator, show upgrade to creator/business account form or button
              else ...[
                EUpgradeToCreatorWidget(upgradeToCreatorController: upgradeToCreatorController)
              ],
            ]
          ),
        ),
      ),
    );
  }
}

class EWaitingWidget extends StatelessWidget {
  const EWaitingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Center(
            child: Image.asset(
              EImages.waitingIllustrationLight,
              width: EHelperFunctions.screenWidth() * 0.6,
            ),
          ),
      
          Text(
            "Waiting for approval",
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center
          ),
          SizedBox(height: ESizes.spaceBtwItems,),
          Text(
            "Your request to upgrade to a creator account is under review. Please wait for the admin to approve your request.",
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
    
          SizedBox(height: ESizes.spaceBtwSections,),
          CircularProgressIndicator(
            color: EColors.primary,
            strokeWidth: 2,
          ),
    
          SizedBox(height: ESizes.spaceBtwSections,)
        ],
      ),
    );
  }
}

