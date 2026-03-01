import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:event_sys/utils/theme/custom_themes/chat_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../controllers/event_chat_room_controller.dart';

class EventChatScreen extends StatelessWidget {
  const EventChatScreen({
    super.key,
    required this.eventId,
    required this.username,
  });
  
  final int eventId;
  final String username;


  @override
  Widget build(BuildContext context) {
    final EventChatController eventChatController = Get.find<EventChatController>();
    if (!eventChatController.isConnected) {
      eventChatController.eventId.value = eventId.toString();
      eventChatController.username.value = username;
      eventChatController.connect();
    }
    final dark = EHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: EAppBar(title: Obx(() => Text('Event Chat #${eventChatController.eventId.value}')), showBackArrow: true,),
      body: Obx(() => Chat(
        theme: CustomChatTheme.defaultTheme(context, dark),
        messages: eventChatController.messages.toList(),
        onSendPressed: (partial) => eventChatController.sendMessage(partial.text),
        user: types.User(id: username, firstName: username),
        inputOptions: InputOptions(
          onTextChanged: (_) => eventChatController.sendTypingSignal(),
        ),
        showUserNames: true,
        nameBuilder: (user) => Text(
          user.firstName ?? '',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        typingIndicatorOptions: TypingIndicatorOptions(
          typingMode: TypingIndicatorMode.name,
          typingUsers: eventChatController.typingUsers
              .map((u) => types.User(id: u, firstName: u))
              .toList(),
        ),
      )),
    );
  }
}