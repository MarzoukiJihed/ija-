import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../common/widgets/login_signup/link_widget.dart';
import '../../../../common/widgets/login_signup/social_buttons.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../common/widgets/login_signup/form_header_widget.dart';
import '../signup/signup.dart';
import 'widgets/login_form_widget.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen ({super.key});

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
                EFormHeading(title: ETexts.loginTitle,),
                SizedBox(height: ESizes.spaceBtwSections),
            
            
            
                /// login form
                ELoginForm(),
                SizedBox(height: ESizes.spaceBtwSections),
            
            
            
                /// divider
                EFormDivider(dividerText: ETexts.orContinueWith),
                SizedBox(height: ESizes.spaceBtwSections),
            
            
            
                /// social buttons
                ESocialButtons(),
                SizedBox(height: ESizes.spaceBtwItems),
            
            
            
                /// sign up link
                ELink(
                  message: ETexts.dontHaveAccount,
                  linkText: ETexts.signUp,
                  onTap: () {
                    Get.to(() => const SignupScreen());
                  },
                ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}