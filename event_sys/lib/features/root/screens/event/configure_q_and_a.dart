import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/common/widgets/not_found/not_found_widget.dart';
import 'package:event_sys/controllers/chat_controller.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'widgets/question_answer_bottomsheet_content.dart';

class ConfigureQAndA extends StatelessWidget {
  const ConfigureQAndA({
    required this.eventId,
    super.key
  });

  final int eventId;

  @override
  Widget build(BuildContext context) {

    final ChatController chatController = Get.find();
    return Obx(() => Scaffold(
        appBar: const EAppBar(
          title: Text('Configure Q&A'),
          showBackArrow: true,
        ),

        bottomNavigationBar: chatController.questionAnswerList.isNotEmpty ? ESingleButtonBottomNavigationBar(
          onPressed: () {
            EHelperFunctions.showBottomSheet(
              EQABottomSheetContent(
                eventId: eventId.toString(),
                chatController: chatController,
              ),
            );
          },
          child: Text("Add another Q&A"),
        ) : null,
             
        body: chatController.questionAnswerList.isNotEmpty ?  SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(ESizes.defaultSpace),
            child: Column(
              children: [
                EListView(
                  itemCount: chatController.questionAnswerList.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(chatController.questionAnswerList[index]["question"]),
                      subtitle: Text(chatController.questionAnswerList[index]["answer"]),
                      trailing: Icon(Icons.arrow_forward_ios),
                    );
                  },
                )
              ],
            ) 
          ),
        ) : Center( 
          child: ENotFoundWidget(
            message: "You did not configure it yet",
            showActionButton: true,
            child: Text("Click to add Q&A"),
            onPressed: () {
              EHelperFunctions.showBottomSheet(
                EQABottomSheetContent(eventId: eventId.toString(), chatController: chatController)
              );
            },
          ),
        ),
      ) 
    );
  }
}