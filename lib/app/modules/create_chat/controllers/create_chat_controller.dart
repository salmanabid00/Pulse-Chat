import 'package:get/get.dart';
import '../../../../app/data/models/user_model.dart';
import '../../../../app/data/models/chat_room_model.dart';
import '../../../../app/data/services/user_service.dart';
import '../../../../app/data/services/chat_service.dart';
import '../../../../app/data/services/auth_service.dart';
import '../../../../app/routes/app_routes.dart';

class CreateChatController extends GetxController {
  final UserService _userService = Get.find<UserService>();
  final ChatService _chatService = Get.find<ChatService>();
  final AuthService _authService = Get.find<AuthService>();

  final users = <UserModel>[].obs;
  final isLoading = true.obs;
  final selectedUsers = <UserModel>[].obs;
  final isGroupMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
  }
  
  void toggleGroupMode() {
    isGroupMode.value = !isGroupMode.value;
    selectedUsers.clear();
  }
  
  void toggleSelection(UserModel user) {
    if (selectedUsers.contains(user)) {
      selectedUsers.remove(user);
    } else {
      selectedUsers.add(user);
    }
  }

  Future<void> createGroup(String name) async {
    if (name.isEmpty || selectedUsers.isEmpty) return;
    
    try {
      List<String> userIds = selectedUsers.map((u) => u.id!).toList();
      String roomId = await _chatService.createGroup(name, userIds);
      
      // Navigate to chat
      // Need to construct model
      ChatRoomModel room = ChatRoomModel(
        id: roomId,
        participants: [...userIds, _authService.currentUser.value!.uid], // Add self just in case (service handles it too but for local model)
        isGroup: true,
        name: name,
        adminIds: [_authService.currentUser.value!.uid],
      );
      
      Get.offNamed(Routes.CHAT, arguments: room);
    } catch (e) {
      Get.snackbar('Error', 'Failed to create group');
    }
  }

  Future<void> loadUsers() async {
    isLoading.value = true;
    try {
      final allUsers = await _userService.getAllUsers();
      // Filter out self
      final currentUid = _authService.currentUser.value?.uid;
      users.value = allUsers.where((u) => u.id != currentUid).toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load users');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> startChat(UserModel user) async {
    if (user.id == null) return;
    try {
      String roomId = await _chatService.createOrGetChatRoom(user.id!);
      
      // Need to construct a ChatRoomModel to pass to ChatView
      // We only have the ID. ChatController expects ChatRoomModel.
      // We can fetch it or construct it locally.
      ChatRoomModel room = ChatRoomModel(
        id: roomId,
        participants: [_authService.currentUser.value!.uid, user.id!],
        otherUser: user,
        // others empty
      );
      
      Get.offNamed(Routes.CHAT, arguments: room);
    } catch (e) {
      Get.snackbar('Error', 'Could not start chat');
    }
  }
}
