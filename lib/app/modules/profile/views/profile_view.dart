import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensure controller is initialized (Lazy loaded in HomeBinding usually, but safety check)
    if (!Get.isRegistered<ProfileController>()) {
      Get.put(ProfileController());
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: Obx(() => Icon(controller.isEditing.value ? Icons.check : Icons.edit)),
            onPressed: controller.toggleEdit,
          )
        ],
      ),
      body: Obx(() {
        final user = controller.user.value;
        if (user == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
                    child: user.photoUrl == null ? const Icon(Icons.person, size: 50) : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.primary,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
                        onPressed: () {
                          // TODO: Implement Image Picker
                          Get.snackbar('Feature', 'Image Upload Implementation Pending');
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              
              if (controller.isEditing.value)
                TextField(
                  controller: controller.nameController,
                  decoration: const InputDecoration(
                    labelText: 'Display Name',
                    prefixIcon: Icon(Icons.person),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(),
                  ),
                )
              else
                ListTile(
                  leading: const Icon(Icons.person, color: AppColors.primary),
                  title: const Text('Name', style: TextStyle(color: Colors.grey)),
                  subtitle: Text(user.name ?? 'Guest', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),

              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.email, color: AppColors.primary),
                title: const Text('Email', style: TextStyle(color: Colors.grey)),
                subtitle: Text(user.email ?? '', style: const TextStyle(fontSize: 16)),
              ),
              
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                  onPressed: controller.signOut,
                  child: const Text('Sign Out'),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }
}
