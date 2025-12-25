import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/data/models/chat_room_model.dart';
import '../../../../app/data/models/message_model.dart';
import '../../../../app/data/services/chat_service.dart';

class ChatController extends GetxController {
  final ChatService _chatService = Get.find<ChatService>();
  
  final messageController = TextEditingController();
  final messages = <MessageModel>[].obs;
  
  late String roomId;
  late ChatRoomModel chatRoom;
  
  // Basic info for UI
  String get name => chatRoom.isGroup == true ? (chatRoom.name ?? 'Group') : (chatRoom.otherUser?.name ?? 'Chat');
  String? get photoUrl => chatRoom.isGroup == true ? chatRoom.groupImage : chatRoom.otherUser?.photoUrl;
  bool get isGroup => chatRoom.isGroup == true;

  @override
  void onInit() {
    super.onInit();
    // Assuming we pass the ChatRoomModel as argument
    if (Get.arguments is ChatRoomModel) {
      chatRoom = Get.arguments as ChatRoomModel;
      if (chatRoom.id != null) {
        roomId = chatRoom.id!;
        bindMessages();
      }
    } else {
      // Handle error or new chat case via other means
    }
  }

  void bindMessages() {
    messages.bindStream(_chatService.getMessages(roomId));
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    messageController.clear();
    try {
      await _chatService.sendMessage(roomId, text);
      // Determine scroll to bottom?
    } catch (e) {
      Get.snackbar('Error', 'Failed to send message');
    }
  }
}
