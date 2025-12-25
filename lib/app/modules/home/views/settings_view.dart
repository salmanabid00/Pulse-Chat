import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import 'subscription_view.dart';
import '../../../../app/data/services/auth_service.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person, color: AppColors.primary),
            title: const Text('Account', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Privacy, Security, Change Number', style: TextStyle(color: Colors.grey)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.notifications, color: AppColors.primary),
            title: const Text('Notifications', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Message, Group & Call Tones', style: TextStyle(color: Colors.grey)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.star, color: Colors.amber),
            title: const Text('Premium', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Subscription Status', style: TextStyle(color: Colors.grey)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () => Get.to(() => const SubscriptionView()),
          ),
          const Divider(color: Colors.grey),
          ListTile(
            leading: const Icon(Icons.help, color: AppColors.primary),
            title: const Text('Help', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Help Center, Contact Us, Privacy Policy', style: TextStyle(color: Colors.grey)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: AppColors.error),
            title: const Text('Log Out', style: TextStyle(color: AppColors.error)),
            onTap: () async {
               await Get.find<AuthService>().signOut();
               Get.offAllNamed('/sign_in');
            },
          ),
        ],
      ),
    );
  }
}
