import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../../core/values/colors.dart';
import '../controllers/chat_controller.dart';
import '../../../data/services/chat_service.dart';

class ChatView extends GetView<ChatController> {
  const ChatView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: controller.photoUrl != null ? NetworkImage(controller.photoUrl!) : null,
              child: controller.photoUrl == null ? Icon(controller.isGroup ? Icons.group : Icons.person) : null,
              radius: 18,
            ),
            SizedBox(width: 10),
            Text(controller.name, style: TextStyle(fontSize: 16)),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.videocam), onPressed: () {}),
          IconButton(icon: Icon(Icons.call), onPressed: () {}),
          IconButton(icon: Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
               if (controller.messages.isEmpty) {
                 return Center(child: Text("Say hello!", style: TextStyle(color: Colors.grey)));
               }
               // Reverse ListView
               return ListView.builder(
                 reverse: true, // Messages from bottom
                 itemCount: controller.messages.length,
                 itemBuilder: (context, index) {
                   final msg = controller.messages[index];
                   final isMe = msg.senderId == Get.find<ChatService>().currentUserId;
                   
                   return Align(
                     alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                     child: Container(
                       margin: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                       padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                       decoration: BoxDecoration(
                         color: isMe ? AppColors.chatBubbleSelf : AppColors.chatBubbleOther,
                         borderRadius: BorderRadius.only(
                           topLeft: Radius.circular(16),
                           topRight: Radius.circular(16),
                           bottomLeft: isMe ? Radius.circular(16) : Radius.circular(0),
                           bottomRight: isMe ? Radius.circular(0) : Radius.circular(16),
                         ),
                       ),
                       child: Column(
                         crossAxisAlignment: CrossAxisAlignment.end,
                         children: [
                           Text(
                             msg.text ?? '', 
                             style: TextStyle(color: Colors.white, fontSize: 15),
                           ),
                           SizedBox(height: 4),
                           if (msg.timestamp != null)
                             Text(
                               timeago.format(msg.timestamp!, locale: 'en_short'),
                               style: TextStyle(color: Colors.white70, fontSize: 10),
                             ),
                         ],
                       ),
                     ),
                   );
                 },
               );
            }),
          ),
          
          // Input Area
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            color: AppColors.surface,
            child: Row(
              children: [
                IconButton(icon: Icon(Icons.add, color: AppColors.primary), onPressed: () {}),
                Expanded(
                  child: TextField(
                    controller: controller.messageController,
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                    style: TextStyle(color: Colors.white),
                    textCapitalization: TextCapitalization.sentences,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: AppColors.primary),
                  onPressed: controller.sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
