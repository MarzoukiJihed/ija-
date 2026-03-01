import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';
import '../../../utils/helpers/helper_functions.dart';


/// An app bar widget that provides a consistent appearance and behavior across the application.
///
/// This widget implements the [PreferredSizeWidget] interface to allow the app bar
/// to be used in the [AppBar] widget and other places that require a widget with
/// a preferred size.
///
/// The preferred size of the app bar is determined by the [AppDeviceUtils.getAppBarHeight()]
/// function, which returns the appropriate height for the current device.
class EAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EAppBar({
    super.key, 
    this.title, 
    this.showBackArrow = false, 
    this.leadingIcon, 
    this.actions, 
    this.leadingOnPressed,
    this.isTransparent = false,
    this.backgroundColor,
  });

  final Widget? title;
  final bool showBackArrow, isTransparent;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? leadingOnPressed;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ESizes.md),
      child: AppBar(
        backgroundColor: isTransparent ? Colors.transparent : backgroundColor,
        automaticallyImplyLeading: false,
        /// The leading widget is the widget that appears on the left side of the app bar.
        /// In this case, it is a back arrow icon that navigates back to the previous screen when pressed.
        /// If [showBackArrow] is false, the leading widget is null.
        /// If [leadingIcon] is not null, the leading widget is an icon button that triggers the [leadingOnPressed] callback when pressed.
        leading: showBackArrow 
          ? IconButton(onPressed: () => Get.back(), icon: Icon(Iconsax.arrow_left, color: dark ? Colors.white : Colors.black)) 
          : leadingIcon != null ? IconButton(onPressed: leadingOnPressed, icon: Icon(leadingIcon)) : null,
        title: title,
        actions: actions,
      ),
    );
  }
  
  @override
  Size get preferredSize => Size.fromHeight(EDeviceUtils.getAppBarHeight());
}