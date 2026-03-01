import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/controllers/chat_controller.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/features/personalization/screens/search_user_screen.dart';
import 'package:event_sys/features/root/screens/chat/messages_screen.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/profile/simple_profile_picture.dart';

class EChatListScreen extends StatelessWidget {
  const EChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);
    final chatController = Get.find<ChatController>();

    return  Obx(() {
      return Scaffold(
          appBar: EAppBar(
            showBackArrow: true,
            title: const Text('Messages'),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(ESizes.defaultSpace),
              child: Column(
                children: [
                  TextFormField(
                    onTap: () => Get.to(() => ESearchUserScreen()),
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'Search',
                      prefixIcon: const Icon(Icons.search),
                      focusedBorder: const OutlineInputBorder().copyWith(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: ESizes.spaceBtwSections),
                  chatController.chats.isNotEmpty ? EListView(
                    itemCount: chatController.chats.length,
                    itemBuilder: (context, index) => GestureDetector(
                      onTap: () async {
                        final meId = Get.find<UserController>().me.value!.id.toString();
                        final isSender = chatController.chats[index].senderId == meId;
                        final otherUserId = isSender 
                          ? chatController.chats[index].recipientId 
                          : chatController.chats[index].senderId;

                        await Get.find<UserController>().getUser(int.parse(otherUserId!));

                        Get.to(() => EChatScreen(
                          chat: chatController.chats[index].id.toString(),
                          receiver: Get.find<UserController>().user.value!,
                          sender: Get.find<UserController>().me.value!,
                        ));
                      },
                      child: ListTile(
                        tileColor: chatController.chats[index].unreadCount! > 0 ? dark ? EColors.darkContainer: EColors.lightContainer : Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 0),
                        leading: EUserProfileImageHandlerWidget(
                          imageUrl: chatController.chats[index].imageUrl!,
                        ),
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${chatController.chats[index].name}', 
                              style: chatController.chats[index].unreadCount! > 0 ? Theme.of(context).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w600) : Theme.of(context).textTheme.bodyLarge,
                            ),
                          ],
                        ),
                        subtitle: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                chatController.chats[index].unreadCount! > 1 ? 'sent ${chatController.chats[index].unreadCount!} messages' : '${chatController.chats[index].lastMessage}', 
                                style: chatController.chats[index].unreadCount! > 0 ? Theme.of(context).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w500) : Theme.of(context).textTheme.labelMedium!.copyWith(fontWeight: FontWeight.w500),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                        )
                      ),
                    ) : SizedBox.shrink()
                ],
              ),
            ),
          ),
        );
      } 
    );
  }
}

