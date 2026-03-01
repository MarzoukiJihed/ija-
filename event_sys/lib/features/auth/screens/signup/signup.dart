import 'package:event_sys/features/auth/screens/login/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/login_signup/form_header_widget.dart';
import '../../../../common/widgets/login_signup/link_widget.dart';
import '../../../../common/widgets/login_signup/social_buttons.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../common/widgets/login_signup/form_divider.dart';
import 'widgets/signup_form_widget.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
            
                /// logo and title
                EFormHeading(title: ETexts.signupTitle),
                SizedBox(height: ESizes.spaceBtwSections,),
            
            
                /// signup form
                ESignupForm(),
                SizedBox(height: ESizes.spaceBtwItems),
            
            
                /// divider
                EFormDivider(dividerText: ETexts.orContinueWith.capitalize!),
                SizedBox(height: ESizes.spaceBtwItems),
            
            
                /// social buttons
                ESocialButtons(),
                SizedBox(height: ESizes.spaceBtwItems),
                
            
                /// sign in link
                ELink(
                  message: ETexts.haveAccount,
                  linkText: ETexts.signIn,
                  onTap: () { 
                    Get.to(() => const LoginScreen());
                  },
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}

