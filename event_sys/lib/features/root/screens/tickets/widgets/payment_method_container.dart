import 'package:event_sys/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class PaymentMethodContainer extends StatelessWidget {
  const PaymentMethodContainer({
    super.key, 
    this.orderId, 
    this.cardType,
  });

  final int? orderId;
  final String? cardType;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);  
    final CopyController copyController = Get.put(CopyController());
    return Container(
      padding: EdgeInsets.all(ESizes.defaultSpace),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.defaultSpace),
        color: dark ? EColors.darkContainer : EColors.lightContainer,
      ),
      child: Column(
        children: [
          if (cardType != null ) ...[
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Payment Methods", style: Theme.of(context).textTheme.bodySmall,),
                Text("$cardType", style: Theme.of(context).textTheme.bodyLarge,),
              ],
            ),
            SizedBox(height: ESizes.spaceBtwItems),
          ],
          if (orderId != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Orde ID", style: Theme.of(context).textTheme.bodySmall,),
                GestureDetector(
                  onTap: () {
                    copyController.copied.value ? null : copyController.copyOrderId("$orderId");
                  },
                  child: Obx(() => Row(
                      children: [
                        Text("$orderId", 
                          style: copyController.copied.value ? Theme.of(context).textTheme.bodySmall : Theme.of(context).textTheme.bodyLarge
                        ),
                        SizedBox(width: ESizes.sm),
                        Icon(
                          copyController.copied.value
                          ? IconsaxPlusBold.copy_success : IconsaxPlusLinear.copy, color: EColors.primary
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class CopyController extends GetxController {
  var copied = false.obs;

  void copyOrderId(String id) {
    EDeviceUtils.copyToClipboard(id);
    copied.value = true;

    Future.delayed(const Duration(seconds: 5), () {
      copied.value = false;
    });
  }
}
