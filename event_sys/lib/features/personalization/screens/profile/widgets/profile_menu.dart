import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

/// this widget is used for displaying the profile menu item
/// with customizable title, value and icon
/// 
/// for example title is "Name" and value is "John Doe" 
/// and icon is Iconsax.arrow_right_34 most of the time
/// 
/// 
class EProfileMenu extends StatelessWidget {
  const EProfileMenu({
    super.key,
    this.action,
    required this.onPressed, 
    required this.title, 
    required this.icon, 
    this.showArrow = true,
    this.showCreatorBadge = false,
    this.color,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String title;
  final Widget? action;
  final bool showArrow, showCreatorBadge;
  final Color? color;

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(0),
        
        child: ListTile(
          leading: Icon(icon, color: color != null ? color! : dark ? Colors.white : Colors.black),
          title: Row(
            children: [
              Text(title, style: color != null ? TextStyle().copyWith(
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
                color: color,
              ) : Theme.of(context).textTheme.bodyLarge, overflow: TextOverflow.ellipsis),
              showCreatorBadge ? Container(
                margin: const EdgeInsets.only(left: ESizes.spaceBtwItems),
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(50),
                      blurRadius: 5,
                      spreadRadius: 1,
                      offset: const Offset(2, 1),
                    ),
                  ],
                  color: EColors.primary,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Text("Creator", style: Theme.of(context).textTheme.labelSmall!.copyWith(
                  fontSize: 10.0,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),),
              ) : const SizedBox(),
            ],
          ),
          trailing: showArrow ? Icon(Iconsax.arrow_right_34, size: 18) : action!,
        )
      ),
    );
  }
}



