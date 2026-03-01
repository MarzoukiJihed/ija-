
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/controllers/auth_controller.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_resend_timer/otp_resend_timer.dart';
import 'package:otp_text_field_v2/otp_field_style_v2.dart';
import 'package:otp_text_field_v2/otp_field_v2.dart';
import '../../../../../common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class OTPVerificationScreen extends StatelessWidget {
  OTPVerificationScreen({super.key});

  final AuthController authController = Get.find();
  final otpController = OtpResendTimerController(initialTime: (60*15));

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: EAppBar(

        showBackArrow: true,
        title: Text(
          ETexts.otpAppBarTitle,
        ),
      ),

      
      bottomNavigationBar: ESingleButtonBottomNavigationBar(
        onPressed: otpController.remainingTime > 0 ? null : () {
          otpController.start();
        },
        child: Text(
          ETexts.resendCode
        ),
      ),


      body: Padding(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: Form(
          child: SingleChildScrollView(
          
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// message
                Text(
                  maxLines: 2,
                  ETexts.otpVerificationTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: ESizes.spaceBtwItems),

                Text(
                  ETexts.otpVerificationSubtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: ESizes.spaceBtwSections,),   
                /// otp widget
                OTPTextFieldV2(
                  length: 4,
                  width: double.infinity,
                  otpFieldStyle: OtpFieldStyle(
                    focusBorderColor: EColors.primary,
                    backgroundColor: dark ? EColors.darkContainer : EColors.lightContainer,
                  ),
                  fieldWidth: EHelperFunctions.screenWidth() * 0.14,
                  style: Theme.of(context).textTheme.bodyLarge!,
                  textFieldAlignment: MainAxisAlignment.spaceAround,
                  autoFocus: true,
                  fieldStyle: FieldStyle.box,
                  outlineBorderRadius: ESizes.cardRadiusSm,
                  onCompleted: (pin) {
                    authController.activateAccount(pin);
                  },
                ),
                SizedBox(height: ESizes.spaceBtwSections),
            
                /// resend otp
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${ETexts.otpresend} ",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    OtpResendTimer(
                      controller: otpController,
                      // messages
                      resendMessage: String.fromCharCode(0),
                      timerMessage: String.fromCharCode(0),
                      holdMessage: String.fromCharCode(0),
                      readyMessage: String.fromCharCode(0),
                    
                      // Styles
                      timerMessageStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: EColors.primary,
                      ),
                      // Auto-start the timer
                      autoStart: true,
                    ),
                  ],
                )
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}