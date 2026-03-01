import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:event_sys/utils/constants/image_strings.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../controllers/dynamic_ui/password_visibility_controller.dart';
import '../../login/login.dart';
import 'widgets/reset_password_form_widget.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final visibilityController = Get.put(PasswordVisibilityController());
    final eventController = Get.put(EventController());


    return Scaffold(


      appBar: EAppBar(
        showBackArrow: true,
        title: Text(
          ETexts.resetPasswordTitle,
        ),
      ),


      bottomNavigationBar: ESingleButtonBottomNavigationBar(
        onPressed: () => Get.to(() => LoginScreen()),
        child: Text(ETexts.eContinue),
      ),


      body: Padding(
        padding: EdgeInsets.all(ESizes.defaultSpace),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

                /// Reset Password illustration
                Image(
                  image: AssetImage(
                    EImages.resetPassword
                  ),
                  width: EHelperFunctions.screenWidth(),
                ),



                /// Reset Password Title
                Text(
                  ETexts.resetPasswordSubTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(height: ESizes.spaceBtwSections),



                /// Reset Password Form
                ResetPasswordFormWidget(visibilityController: visibilityController, eventController: eventController),
            ],
          ),
        ),
      ),
    );
  }
}

