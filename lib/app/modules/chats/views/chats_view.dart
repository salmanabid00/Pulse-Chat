import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../../core/values/colors.dart';
import '../../../../app/routes/app_routes.dart';
import '../controllers/chats_controller.dart';

class ChatsView extends GetView<ChatsController> {
  const ChatsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine if controller is registered. If used in Home, it might need lazyPut or Put in HomeBinding.
    // For safety, we can put it here or rely on HomeBinding.
    if (!Get.isRegistered<ChatsController>()) {
      Get.put(ChatsController()); // Auto-init if missing
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: Obx(() {
        if (controller.chatRooms.isEmpty) {
          return Center(child: Text('No chats yet. Start one!', style: TextStyle(color: Colors.grey)));
        }
        return ListView.builder(
          itemCount: controller.chatRooms.length,
          itemBuilder: (context, index) {
            final room = controller.chatRooms[index];
            final isGroup = room.isGroup == true;
            final name = isGroup ? room.name : room.otherUser?.name ?? 'Unknown';
            final image = isGroup ? room.groupImage : room.otherUser?.photoUrl;
            
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.surface,
                backgroundImage: image != null ? NetworkImage(image) : null,
                child: image == null ? Icon(isGroup ? Icons.group : Icons.person, color: Colors.white) : null,
              ),
              title: Text(name ?? 'Chat', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                room.lastMessage ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (room.lastMessageTime != null)
                    Text(
                      timeago.format(room.lastMessageTime!),
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  if ((room.unreadCount ?? 0) > 0)
                    Container(
                      margin: EdgeInsets.only(top: 4),
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${room.unreadCount}',
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ),
                ],
              ),
              onTap: () {
                // Navigate to Chat Screen
                Get.toNamed(Routes.CHAT, arguments: room);
              },
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Go to create chat/group
          // For now, let's just show a simple way to create a chat (e.g. valid users list to pick from)
          // We need a "New Chat" screen.
          Get.toNamed(Routes.CREATE_GROUP); // Using Create Room logic for now or specific route
        },
        child: Icon(Icons.add),
        backgroundColor: AppColors.primary,
      ),
    );
  }
}
