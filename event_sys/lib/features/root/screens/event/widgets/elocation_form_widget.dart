import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/custom_form_fields/dropdown_form_field_widget.dart';
import '../../../../../controllers/event_controller.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class ELocationFormField extends StatelessWidget {
  const ELocationFormField({
    super.key,
    required this.eventController,
  });

  final EventController eventController;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    eventController.clearLocation();
    return Obx(() => TextFormField(
        readOnly: true,
        decoration: InputDecoration(
          prefixIcon: Icon(Iconsax.location),
          hintText: eventController.location.value.isEmpty ? ETexts.eventLocation : eventController.location.value,
          hintStyle: eventController.location.value.isEmpty ? TextStyle(color: EColors.darkgrey) 
            : dark ? TextStyle(color: EColors.white) : TextStyle(color: EColors.black),
        ),
        onTap: () {
          showDialog(context: context, builder: (context) {
            return Obx(() => AlertDialog(
                    backgroundColor: dark ? EColors.darkContainer : EColors.white,
                    title: Text(
                      ETexts.eventLocation,
                      textAlign: TextAlign.center,
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                      // Liste déroulante Ville
                        EDropDownButtonFormField(
                          value: eventController.selectedGovernorate.value.isEmpty ? null : eventController.selectedGovernorate.value,
                          controller: eventController,
                          items: eventController.governorates, 
                          hintText: ETexts.selectGovernorate,
                          onChanged: (governorate) {
                            eventController.setGovernorate(governorate!);
                          },
                        ),
                        SizedBox(height: ESizes.spaceBtwItems),
                
                        // Liste déroulante Délégation
                        EDropDownButtonFormField(
                          value: eventController.selectedDelegation.value.isEmpty ? null : eventController.selectedDelegation.value,
                          controller: eventController,
                          items: eventController.delegations,
                          hintText: ETexts.selectCity,
                          onChanged: (delegation) {
                            eventController.setDelegation(delegation!);
                          },
                        ),
                        SizedBox(height: ESizes.spaceBtwItems),
                
                        // Liste déroulante Localité
                        EDropDownButtonFormField(
                          value: eventController.selectedArea.value.isEmpty ? null : eventController.selectedArea.value,
                          controller: eventController,
                          items: eventController.areas,
                          hintText: ETexts.selectArea,
                          onChanged: (area) {
                            eventController.selectedArea.value = area!;
                          },
                        ),
                        SizedBox(height: ESizes.spaceBtwItems),
                
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: ETexts.exactLocation,
                          ),
                          onChanged: (value) => eventController.setAddress(value),
                        ),
                      ],
                    ),
                    actions: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Get.back(),
                              child: Text(ETexts.cancel),
                            ),
                          ),
                          SizedBox(width: ESizes.spaceBtwItems),
                  
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                padding: EdgeInsets.symmetric(
                                  horizontal: ESizes.sm,
                                  vertical: ESizes.md,
                                )
                              ),
                              onPressed: () {
                                eventController.setLocation();
                                Get.back();
                              },
                              child: Text(ETexts.eSave),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
            );
          });
        },
      ),
    );
  }
}
