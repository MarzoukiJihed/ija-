import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/utils/constants/maps.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../common/widgets/custom_form_fields/dropdown_form_field_widget.dart';
import '../../../../common/widgets/profile/editable_profile_picture.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController controller = Get.find();
    
    return Scaffold(
      appBar: EAppBar(
        showBackArrow: true,
        title: Text(ETexts.editProfile),
      ),

      bottomNavigationBar: ESingleButtonBottomNavigationBar(
        onPressed: () => controller.updateUser(),
        child: Text(ETexts.eContinue)
      ),
      
      body: Padding(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: Obx(() {

          if (controller.me.value == null) {
            return Center(child: CircularProgressIndicator()); // Show loading while fetching user details
          }

          return SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                // -- Profile Picture
                EEditableProfilePicture(
                  imageUrl: controller.me.value?.profilePicture,
                ),
                SizedBox(height: ESizes.spaceBtwSections * 2,),
            
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: controller.me.value?.firstName ?? '',
                        decoration: InputDecoration(
                          prefixIcon: Icon(Iconsax.user),
                          hintText: ETexts.firstName,
                          border: InputBorder.none,
                        ),
                        onChanged: (value) {
                          controller.firstName.value = value;
                        },
                      ),
                    ),
                    SizedBox(width: ESizes.spaceBtwInputFields,),
          
                    Expanded(
                      child: TextFormField(
                        initialValue: controller.me.value?.lastName ?? '',
                        decoration: InputDecoration(
                          prefixIcon: Icon(Iconsax.user),
                          hintText: ETexts.lastName,
                          border: InputBorder.none,
                        ),
                        onChanged: (value) {
                          controller.lastName.value = value;
                        }
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ESizes.spaceBtwSections,),
          
                TextFormField(
                  readOnly: true,
                  decoration: InputDecoration(
                    focusedBorder: const OutlineInputBorder().copyWith(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(Iconsax.sms),
                    hintText: controller.me.value?.email ?? '',
                  ),
                  onChanged: (value) {
                    controller.email.value = value;
                  }
                ),
                SizedBox(height: ESizes.spaceBtwSections,),
                
                TextFormField(
                  initialValue: controller.me.value?.phoneNumber ?? '',
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.call),
                    hintText: ETexts.phoneNo,
                  ),
                  onChanged: (value) {
                    controller.phoneNumber.value = value;
                  }
                ),
                SizedBox(height: ESizes.spaceBtwSections,),
                
                //insert a dropdown for gender type
                EDropDownButtonFormField(
                  showIcon: true,
                  hintStyle: TextStyle(
                    color: Colors.amber,
                  ),
                  icon: Icon(
                    controller.gender.value.capitalizeFirst == 'Male' || controller.me.value?.gender.capitalizeFirst == 'Male'
                        ? Iconsax.man
                        : Iconsax.woman,
                    color: controller.gender.value.capitalizeFirst == 'Male' || controller.me.value?.gender.capitalizeFirst == 'Male'
                        ? Colors.blue
                        : Colors.pink,
                  ),
                  hintText: controller.me.value?.gender.capitalizeFirst ?? ETexts.gender,
                  
                  items: ['Male', 'Female'],
                  onChanged: (value) {
                    controller.gender.value = value!;
                  },
                ),
                SizedBox(height: ESizes.spaceBtwSections,),

                EDropDownButtonFormField(
                  showIcon: true,
                  icon: Icon(IconsaxPlusLinear.location),
                  hintText: controller.me.value!.address.isNotEmpty ? controller.me.value!.address : "I am from",
                  items: Maps.tunisia.keys.toList(),
                  onChanged: (value) {
                    controller.address.value = value!;
                  },
                )
              ],
            ),
          );
        }),
      ),
    );
  }  
}


