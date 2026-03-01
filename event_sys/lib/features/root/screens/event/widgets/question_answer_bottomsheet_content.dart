import 'package:flutter/material.dart';

import '../../../../../controllers/chat_controller.dart';
import '../../../../../utils/constants/sizes.dart';

class EQABottomSheetContent extends StatelessWidget {
  const EQABottomSheetContent({
    super.key,
    required this.chatController,
    required this.eventId,
  });

  final ChatController chatController;
  final String eventId;

  @override
  Widget build(BuildContext context) {

    final questionText = TextEditingController();
    final answerText = TextEditingController();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(ESizes.defaultSpace),
        child: Column(
          children: [
            TextFormField(
              controller: questionText,
              decoration: InputDecoration(
                hintText: 'Question',
              ),
            ),
            SizedBox(height: ESizes.spaceBtwInputFields,),
    
            TextFormField(
              controller: answerText,
              decoration: InputDecoration(
                hintText: 'Answer',
              ),
            ),
            SizedBox(height: ESizes.spaceBtwInputFields,),
           
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  // Add the question and answer to the list
                  var request = {
                    'question': questionText.text,
                    'answer': answerText.text,
                    'eventId': eventId,
                  };

                  chatController.questionAnswerList.add(request);

                  chatController.addQuestionAnswerToDB(
                    request['question']!,
                    request['answer']!,
                    request['eventId']!,
                  );

                  //await eventController.addQuestionAnswerToDB();
                  // Close the bottom sheet
                },
                child: Text('Add'),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}