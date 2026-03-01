import 'package:event_sys/utils/constants/colors.dart';
import 'package:flutter/material.dart';


/// a widget that displays a section header with a title and an optional action button 
/// incase the user wants to see all the items in the section
/// if the [showActionButton] is false, the button will not be displayed
/// the customizable properties are: [title], [buttonTitle], [textColor] and [onPressed] function
class ESectionHeading extends StatelessWidget {
  const ESectionHeading({
    super.key, 
    this.textColor, 
    this.showActionButton = true, 
    required this.title, 
    this.buttonTitle = "view all", 
    this.onPressed
  });

  final Color? textColor;
  final bool showActionButton;
  final String title, buttonTitle;
  /// The optional callback function to be executed when the action button is pressed.
  /// This allows the caller to provide custom behavior when the action button is clicked.
  /// The callback function has no parameters and returns no value.
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title, 
          style: Theme.of(context).textTheme.headlineSmall!.apply(color: textColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showActionButton) TextButton(onPressed: onPressed, child: Text(buttonTitle, style: Theme.of(context).textTheme.bodySmall!.apply(color: EColors.primary)))
      ],
    );
  }
}