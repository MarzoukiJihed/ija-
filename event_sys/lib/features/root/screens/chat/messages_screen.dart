
import 'package:event_sys/common/widgets/profile/simple_profile_picture.dart';
import 'package:event_sys/controllers/chat_controller.dart';
import 'package:event_sys/models/message_response.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:event_sys/utils/theme/custom_themes/chat_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:intl/intl.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../models/user.dart';

class EChatScreen extends StatelessWidget {
  const EChatScreen({
    super.key,
    required this.sender,
    required this.receiver,
    required this.chat,
  });

  final User sender, receiver;
  final String chat;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final chatController = Get.find<ChatController>();
    chatController.getAllMessagesByChatId(chat);
    chatController.setMessagesToSeen(chat);
    return Obx(
      () => Scaffold(

        appBar: EAppBar(
          showBackArrow: true,
          actions: [
            Icon(IconsaxPlusLinear.more)
          ],
          title: Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  EUserProfileImageHandlerWidget(
                    imageUrl: receiver.profilePicture,
                    radius: 18,
                  ),
                  Positioned(
                    bottom: 0,
                    right: -4,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: dark ? Colors.black : Colors.white,
                          width: 2,
                        ),
                        color: Colors.greenAccent.shade400,
                        shape: BoxShape.circle,
                      ),
                      child: const SizedBox()
                    ),
                  ),
                ],
              ),
              const SizedBox(width: ESizes.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${receiver.firstName} ${receiver.lastName}",
                    style: Theme.of(context).textTheme.bodyLarge
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "Online",
                    style: Theme.of(context).textTheme.labelMedium
                  )
                ],
              ),
            ],
          ),
        ),
        body: Chat(
          // typingIndicatorOptions: TypingIndicatorOptions(
          //   animationSpeed: Duration(seconds: 1),
                
          //   typingMode: TypingIndicatorMode.avatar,
          //   typingUsers: [
          //     types.User(
          //       id: sender.id.toString(),
          //       firstName: receiver.firstName,
          //       imageUrl: receiver.profilePicture
          //     ),
          //   ]
          // ),

          theme: CustomChatTheme.defaultTheme(context, dark),

          avatarBuilder: (author) {
            final isSender = author.id == sender.id.toString();
            return Padding(
              padding: const EdgeInsets.only(top: 10, right: 10, left: 2),
              child: EUserProfileImageHandlerWidget(
                imageUrl: isSender ? sender.profilePicture : receiver.profilePicture,
                radius: 16,
              ),
            );
          },
          messages: chatController.messages
              .map(
                (message) => types.TextMessage(
                  
                  author: types.User(
                    id: message.senderId.toString(),
                    imageUrl: message.senderId.toString() == sender.id.toString() ? sender.profilePicture : receiver.profilePicture,
                  ),
                  createdAt: message.createdAt.millisecondsSinceEpoch,
                  id: message.id.toString(),
                  text: message.content,
                  showStatus: true,
                  status: types.Status.seen,
                ),
              )
              .toList()
            ..sort((a, b) => b.createdAt!.compareTo(a.createdAt!)),
          isLastPage: true,
          showUserAvatars: true,
          showUserNames: false,
          timeFormat: DateFormat('h:mm a'),
          onSendPressed: (message) {
            chatController.messages.add(
              MessageResponse(
                senderId: sender.id.toString(),
                receiverId: receiver.id.toString(),
                content: message.text,
                createdAt: DateTime.now(),
                type: "TEXT",
                media: null,
                state: 'SEEN',
              ),
            );
            chatController.sendMessage(
              chat,
              message.text,
              sender.id.toString(),
              receiver.id.toString(),
            );
          },
          user: types.User(id: sender.id.toString()),
        ),
      ),
    );
  }
}