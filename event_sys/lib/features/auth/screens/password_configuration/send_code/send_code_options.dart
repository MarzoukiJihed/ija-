import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/features/auth/screens/password_configuration/otp_verification/otp_verification.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import '../../../controllers/data_controllers/selected_option_controller.dart';
import '/utils/constants/image_strings.dart';
import '/utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '/utils/constants/sizes.dart';
import 'widgets/contact_options_widget.dart';



class SendCodeOptionsScreen extends StatelessWidget {
  const SendCodeOptionsScreen({super.key});

  /// this controller is responsible of prooving the selected option
  /// and passing the contact info to the next screen

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);
    final SendCodeController controller = Get.put(SendCodeController());
    

    return Scaffold(



      appBar: EAppBar(
        showBackArrow: true,
        title: Text("Forgot password")
      ),



      bottomNavigationBar: ESingleButtonBottomNavigationBar(
        child: Text(ETexts.eContinue),
        onPressed: () { 
          Get.to(() => OTPVerificationScreen());
        },
      ),



      body: Padding(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            
            
                /// Illustration
                Image(
                  image: AssetImage(
                    dark ? EImages.sendIllustrationDark :
                    EImages.sendIllustration,
                  ),
                  width: EHelperFunctions.screenWidth() * 0.6,
                ),
                SizedBox(height: ESizes.spaceBtwItems),
            
            
                /// Title
                Text(
                  ETexts.selectSendCodeMethod,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: ESizes.spaceBtwSections),
            
            
                /// Options to send code
                EContactOptionsWidget(controller: controller),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


