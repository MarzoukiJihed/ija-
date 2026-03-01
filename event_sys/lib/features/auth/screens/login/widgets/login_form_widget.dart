import 'package:event_sys/controllers/auth_controller.dart';
import 'package:event_sys/features/auth/screens/password_configuration/send_code/send_code_options.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/validators/validators.dart';
import '../../../controllers/dynamic_ui/password_visibility_controller.dart';
import '../../../controllers/dynamic_ui/toggling_controller.dart';

class ELoginForm extends StatelessWidget {
  const ELoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final visibilityController = Get.put(PasswordVisibilityController());

    final togglingController = Get.put(TogglingController());

    final authController = Get.find<AuthController>();

    final TextEditingController passwordController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Column(
        children: [
      
          /// email field
          TextFormField(
            validator: (value) => EValidator.validateEmail(value),
            controller: emailController,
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
                hintText: ETexts.password,
                suffixIcon: GestureDetector(
                  child: Icon(visibilityController.passwordStatusIcon.value),
                  onTap: () => visibilityController.togglePasswordVisibility(),
                )
              ),
            ),
          ),
          SizedBox(height: ESizes.spaceBtwItems),
      
          /// remember me and forget password
          Row(
            children: [
              Obx(() => Checkbox(
                value: togglingController.isChecked.value,
                onChanged: (value) => togglingController.toggleCheckbox(),
              )),
              const Text(ETexts.rememberMe),
              const Spacer(),
              GestureDetector(
                onTap: () => Get.to(() => const SendCodeOptionsScreen()),
                child: Text(
                  ETexts.forgotPassword,
                  style: TextStyle(
                    color: EColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ESizes.spaceBtwSections),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 50),
            ),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                authController.login(emailController.text.trim(), passwordController.text.trim());
                emailController.clear();
                passwordController.clear();
              }
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}