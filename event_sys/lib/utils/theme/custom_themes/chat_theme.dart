import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class CustomChatTheme {
  static DefaultChatTheme defaultTheme(BuildContext context, bool darkMode) => DefaultChatTheme(
    backgroundColor: Colors.transparent,
    inputBackgroundColor: darkMode ? EColors.black : EColors.white,
    inputTextColor: darkMode ? Colors.white : Colors.black87,
    inputTextStyle: const TextStyle(fontSize: 14),
    inputTextCursorColor: Theme.of(context).primaryColor,
    inputBorderRadius: BorderRadius.circular(ESizes.buttonRadius),
    inputTextDecoration: InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ESizes.buttonRadius),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ESizes.buttonRadius),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ESizes.buttonRadius),
        borderSide: BorderSide.none,
      ),
      filled: true,
      hintText: "Message",
      hintStyle: TextStyle(fontSize: 16, color: darkMode ? Colors.white54 : Colors.black38),
    ),    inputPadding: const EdgeInsets.all(8),
    sendButtonIcon: Icon(
      IconsaxPlusBold.send_1,
      color: Theme.of(context).primaryColor,
      size: 26,
    ),
    messageBorderRadius: ESizes.buttonRadius,
    primaryColor: EColors.primary,
    secondaryColor: darkMode ? const Color(0xFF2C2C2C) : const Color(0xFFF0F2FA),
    messageInsetsHorizontal: 12,
    messageInsetsVertical: 2,
    sentMessageBodyTextStyle: TextStyle(
      fontSize: 16,
      color: darkMode ? Colors.white : Colors.white,
    ),
    seenIcon: const Icon(
      Icons.done_all_rounded,
      color: EColors.primary,
      size: 16,
    ),
    receivedMessageBodyTextStyle: TextStyle(
      fontSize: 16,
      color: darkMode ? Colors.white : const Color(0xFF222C42),
    ),
    userAvatarNameColors: [Theme.of(context).primaryColor],
    userNameTextStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 15,
    ),
    dateDividerTextStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
          fontWeight: FontWeight.w500,
          color: darkMode ? Colors.grey[400] : Colors.grey[600],
        ),
    attachmentButtonIcon: Icon(
      Icons.attach_file_rounded,
      color: Theme.of(context).primaryColor,
      size: 24,
    ),
        
    typingIndicatorTheme: TypingIndicatorTheme(
      bubbleColor: Colors.transparent,
      countAvatarColor: Theme.of(context).primaryColor,
      countTextColor: darkMode ? Colors.white : Colors.white,
      animatedCirclesColor: Theme.of(context).primaryColor,
      animatedCircleSize: 5,
      bubbleBorder: const BorderRadius.all(Radius.circular(27)),  
      multipleUserTextStyle: Theme.of(context).textTheme.bodySmall!,
    ),
    inputContainerDecoration: BoxDecoration(
      color: darkMode ? EColors.black : EColors.white,
    ),
  );
}