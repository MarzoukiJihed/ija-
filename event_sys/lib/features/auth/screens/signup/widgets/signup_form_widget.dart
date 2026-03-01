import 'package:event_sys/controllers/auth_controller.dart';
import 'package:event_sys/features/auth/controllers/dynamic_ui/password_visibility_controller.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/validators/validators.dart';
import '../../../controllers/dynamic_ui/toggling_controller.dart';

class ESignupForm extends StatelessWidget {
  const ESignupForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final visibilityController = Get.put(PasswordVisibilityController());
    final authController = Get.find<AuthController>();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController firstNameController = TextEditingController();
    final TextEditingController lastNameController = TextEditingController();

    final TogglingController togglingController = Get.put(TogglingController());
    final formKey = GlobalKey<FormState>();

    return Form(
      key: formKey,
      child: Column(
        children: [
          /// first & last name
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  validator:(value) => EValidator.validateField(value),
                  controller: firstNameController,
                  expands: false,
                  decoration: InputDecoration(
                    hintText: ETexts.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              SizedBox(width: ESizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  validator:(value) => EValidator.validateField(value),
                  controller: lastNameController,
                  expands: false,
                  decoration: InputDecoration(
                    hintText: ETexts.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ESizes.spaceBtwInputFields),
      
          /// email field
          TextFormField(
            validator: (value) => EValidator.validateEmail(value),
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.sms),
              hintText: ETexts.email,
            ),
          ),
          SizedBox(height: ESizes.spaceBtwInputFields),
      
          /// password field
          Obx(() => TextFormField(
              validator: (value) => EValidator.validatePassword(value),
              controller: passwordController,
              keyboardType: TextInputType.visiblePassword,
              obscureText: visibilityController.isPasswordVisible.value,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.lock),
                suffixIcon: GestureDetector(
                  child: Icon(visibilityController.passwordStatusIcon.value),
                  onTap: () => visibilityController.togglePasswordVisibility(),
                ),
                hintText: ETexts.password,
              ),
            ),
          ),
          SizedBox(height: ESizes.spaceBtwItems),
      
          /// confirm password field
          Obx(() => TextFormField(
              validator: (value) => EValidator.validateConfirmPassword(value, passwordController.text),
              controller: confirmPasswordController,
              keyboardType: TextInputType.visiblePassword,
              obscureText: visibilityController.isPasswordVisible.value,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.lock),
                hintText: ETexts.confirmPassword,
              ),
            ),
          ),
          SizedBox(height: ESizes.spaceBtwItems),
      
          /// terms and conditions
          GestureDetector(
            onTap: () => togglingController.toggleCheckbox(),
            child: Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Obx(() => Checkbox(
                      value: togglingController.isChecked.value,
                      onChanged: (value) => { },
                    )),
                  ),                
                  SizedBox(width: ESizes.spaceBtwItems),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: '${ETexts.iAgreeTo} ', style: Theme.of(context).textTheme.bodySmall),
                          TextSpan(
                            text: ETexts.privacyPolicy,
                            style: Theme.of(context).textTheme.bodyMedium!.apply(
                              color: dark ? EColors.white : EColors.primary,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          TextSpan(text: ' ${ETexts.and} ', style: Theme.of(context).textTheme.bodySmall),
                          TextSpan(
                            text: ETexts.termsOfUse,
                            style: Theme.of(context).textTheme.bodyMedium!.apply(
                              color: dark ? EColors.white : EColors.primary,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          ),
          SizedBox(height: ESizes.spaceBtwSections),
          Obx(
            () => ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: authController.isLoading.value ? EColors.buttonDisable : EColors.buttonPrimary,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: authController.isLoading.value
                ? null
                : () {
                    if (formKey.currentState!.validate()) {
                      authController.register(
                        firstNameController.text,
                        lastNameController.text,
                        emailController.text,
                        passwordController.text,
                        confirmPasswordController.text,
                      );
                      firstNameController.clear();
                      lastNameController.clear();
                      emailController.clear();
                      passwordController.clear();
                      confirmPasswordController.clear();
                    }
                  },
              child: authController.isLoading.value
                ? CircularProgressIndicator(
                    color: EColors.white,
                    strokeWidth: 2,
                  )
                : Text(ETexts.signUp),
            ),
          ) 
        ]
      ),
    );
  }
}

