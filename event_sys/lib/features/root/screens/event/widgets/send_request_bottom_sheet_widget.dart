import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../controllers/upgrade_to_creator_controller.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class ESendRequestBottomSheetContent extends StatelessWidget {
  const ESendRequestBottomSheetContent({
    super.key,
    required this.upgradeToCreatorController,
  });

  final UpgradeToCreatorController upgradeToCreatorController;

  @override
  Widget build(BuildContext context) {
    
    final reasonMessageController = TextEditingController();
    final formKey = GlobalKey<FormState>() ;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(ESizes.defaultSpace),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Text(
                  "Send A Request",
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: ESizes.spaceBtwSections,),
              Text(
                "Write Your Reason",
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.start,
              ),
              SizedBox(height: ESizes.spaceBtwItems,),
              Text(
                ETexts.sendRequestTitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.start,
              ),
              SizedBox(height: ESizes.spaceBtwItems,),
              TextFormField(
                controller: reasonMessageController,
                maxLines: 5,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  hintText: "Enter your message here...",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'the parameter is required';
                  }
                  if (value.length < 50) {
                    return 'Your reason should be at least 50 characters long';
                  }
                  return null;
                },
                onChanged: (value) { },
              ),
              SizedBox(height: ESizes.spaceBtwItems,),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(ESizes.borderRadiusMd),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: ESizes.sm,
                          vertical: ESizes.sm,
                        )
                      ),
                      onPressed: () => Get.back(), 
                      child: Text(ETexts.cancel)
                    ),
                  ),
                  SizedBox(width: ESizes.spaceBtwItems,),
                  Expanded(
                    child: ElevatedButton(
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
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          upgradeToCreatorController.sendRequest(reasonMessageController.text);
                          Get.back();
                        }
                      }, 
                      child: Text(ETexts.submit)
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}