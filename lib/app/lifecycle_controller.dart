import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'data/services/auth_service.dart';

class LifecycleController extends GetxController with WidgetsBindingObserver {
  AuthService get _authService => Get.find<AuthService>();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_authService.currentUser.value != null) {
      final uid = _authService.currentUser.value!.uid;
      
      if (state == AppLifecycleState.resumed) {
        _updateStatus(uid, true);
      } else if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
        _updateStatus(uid, false);
      }
    }
  }

  Future<void> _updateStatus(String uid, bool isOnline) async {
    await _db.collection('users').doc(uid).update({
      'isOnline': isOnline,
      'lastSeen': FieldValue.serverTimestamp(),
    });
  }
}
