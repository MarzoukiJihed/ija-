import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class CodeQrContainer extends StatelessWidget {
  const CodeQrContainer({
    super.key,
    this.orderId,
  });

  final int? orderId;

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    return Container(
      padding: EdgeInsets.all(ESizes.defaultSpace),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.defaultSpace),
        color: dark ? EColors.darkContainer : EColors.lightContainer,
      ),
      child: Container(
        padding: EdgeInsets.all(ESizes.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ESizes.defaultSpace),
          color: EColors.white,
        ),
        child: PrettyQrView.data(
          data: orderId.toString(),
          decoration: const PrettyQrDecoration(
            shape:  PrettyQrSmoothSymbol(
              roundFactor: 0.5,
              color: PrettyQrBrush.gradient(gradient: EColors.linearGradient),
            ),
          ),
        ),
      )
    );
  }
}