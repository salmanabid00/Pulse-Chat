import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../controllers/create_chat_controller.dart';

class CreateChatView extends GetView<CreateChatController> {
  const CreateChatView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Obx(() => Text(controller.isGroupMode.value ? 'New Group' : 'New Chat')),
        actions: [
          Obx(() => TextButton(
            onPressed: controller.toggleGroupMode,
            child: Text(controller.isGroupMode.value ? 'Cancel' : 'Create Group', style: TextStyle(color: AppColors.primary)),
          ))
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (controller.users.isEmpty) {
          return Center(child: Text('No other users found', style: TextStyle(color: Colors.grey)));
        }
        return ListView.builder(
          itemCount: controller.users.length,
          itemBuilder: (context, index) {
            final user = controller.users[index];
            final isSelected = controller.selectedUsers.contains(user);
            
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
                child: user.photoUrl == null ? Icon(Icons.person) : null,
              ),
              title: Text(user.name ?? 'Unknown', style: TextStyle(color: Colors.white)),
              subtitle: Text(user.email ?? '', style: TextStyle(color: Colors.grey)),
              trailing: controller.isGroupMode.value 
                  ? Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AppColors.primary : Colors.grey)
                  : null,
              onTap: () {
                if (controller.isGroupMode.value) {
                  controller.toggleSelection(user);
                } else {
                  controller.startChat(user);
                }
              },
            );
          },
        );
      }),
      floatingActionButton: Obx(() => controller.isGroupMode.value && controller.selectedUsers.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => _showGroupDialog(context, controller),
              label: Text('Next (${controller.selectedUsers.length})'),
              icon: Icon(Icons.arrow_forward),
            )
          : SizedBox.shrink()),
    );
  }
  
  void _showGroupDialog(BuildContext context, CreateChatController controller) {
    final txtCtrl = TextEditingController();
    Get.defaultDialog(
      title: 'Group Details',
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: txtCtrl,
          decoration: InputDecoration(hintText: 'Group Name', filled: true),
        ),
      ),
      textConfirm: 'Create',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      onConfirm: () {
        if (txtCtrl.text.isNotEmpty) {
           controller.createGroup(txtCtrl.text.trim());
           Get.back(); // Close dialog. createGroup will navigate away.
        }
      }
    );
  }
}
