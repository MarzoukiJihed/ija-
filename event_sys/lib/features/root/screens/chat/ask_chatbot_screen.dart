

// class ChatBotScreen extends StatelessWidget {

//    ChatBotScreen({super.key, required this.eventId});
//   final int eventId;
//   final ChatController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Event ChatBot')),
//       body: Obx(
//         () => Chat(
//           messages: controller,
//           onSendPressed: _onSendPressed,
//           user: controller.user,
//           showUserAvatars: true,
//           showUserNames: true,
//         ),
//       ),
//     );
//   }
// }