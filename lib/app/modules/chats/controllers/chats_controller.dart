import 'package:get/get.dart';
import '../../../../app/data/models/chat_room_model.dart';
import '../../../../app/data/services/chat_service.dart';
import '../../../../app/data/services/user_service.dart';

class ChatsController extends GetxController {
  final ChatService _chatService = Get.find<ChatService>();
  final UserService _userService = Get.find<UserService>();

  final chatRooms = <ChatRoomModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    chatRooms.bindStream(_chatService.getChatRooms().asyncMap((rooms) async {
      // Enrich rooms with user data
      // This might be heavy for many rooms. Optimally, cache users or store minimal data in room.
      // For MVP/Demo: Fetching is fine.
      for (var room in rooms) {
        if (room.isGroup == true) {
          // It's a group, name and image are in the model
          // No need to fetch otherUser, but we might want to fetch latest sender name?
          // leaving otherUser null is fine, UI handles it.
        } else {
          final otherId = room.participants?.firstWhere((id) => id != _chatService.currentUserId, orElse: () => '');
          if (otherId != null && otherId.isNotEmpty) {
            room.otherUser = await _userService.getUser(otherId);
          }
        }
      }
      return rooms;
    }));
  }
}
