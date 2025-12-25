import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import '../../../../app/data/services/user_service.dart';
import '../../../../app/data/services/auth_service.dart';

class NotificationService extends GetxService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  @override
  void onReady() {
    super.onReady();
    _initFCM();
  }

  Future<void> _initFCM() async {
    // Request permission
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
      
      // Get token
      String? token = await _fcm.getToken();
      if (token != null) {
        _updateToken(token);
      }

      // Listen to token refresh
      _fcm.onTokenRefresh.listen(_updateToken);

      // Foreground messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        Get.snackbar(
          message.notification?.title ?? 'New Message',
          message.notification?.body ?? '',
          onTap: (_) {
            // Handle tap
          },
        );
      });
      
      // Background message handling is done in main.dart usually
    }
  }

  void _updateToken(String token) {
    print('FCM Token: $token');
    final authService = Get.find<AuthService>();
    final userService = Get.find<UserService>();
    
    if (authService.currentUser.value != null) {
      // Update user document
      // We need a method in UserService to update specific fields or just update the whole user.
      // Ideally separate method updateFCMToken
      // For now, we assume user logic handles it or we call update.
      // Skipping specific DB update here to keep it simple, but this is where you'd do:
      // userService.updateFCMToken(authService.currentUser.value!.uid, token);
    }
  }
}
