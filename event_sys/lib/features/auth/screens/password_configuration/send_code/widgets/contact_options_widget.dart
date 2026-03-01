import 'package:event_sys/features/auth/screens/password_configuration/send_code/widgets/send_code_option_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/constants/text_strings.dart';
import '../../../../../../utils/formatters/formatter.dart';
import '../../../../controllers/data_controllers/selected_option_controller.dart';

class EContactOptionsWidget extends StatelessWidget {
  const EContactOptionsWidget({
    super.key,
    required this.controller,
  });

  final SendCodeController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
                
        /// send code via sms
        Obx(() => EOptionsTile(
            icon: Iconsax.message,
            title: ETexts.sendViaSms,
            subtitle: EFormatter.formatPhoneNumberHidden("96999504"),
            isSelected: controller.selectedOption.value == "sms",
            onTap: ()  {
              controller.selectOption("sms");
              controller.setContact("96999504");
            },
          ),
        ),
        SizedBox(height: ESizes.spaceBtwItems),
                
        /// send code via email
        Obx(() => EOptionsTile(
            icon: Iconsax.sms,
            title: ETexts.sendViaEmail,
            subtitle: EFormatter.formatEmailHidden("jemeiwissem@gmail.com"),
            isSelected: controller.selectedOption.value == "email",
            onTap: (){
              controller.selectOption("email");
              controller.setContact("jemeiwissem@gmail.com");
    
            }
          ),
        ),
      ],
    );
  }
}
