import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/user_model.dart';

class UserService extends GetxService {
  static UserService get to => Get.find();
  
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String collection = 'users';

  Future<void> createUser(UserModel user) async {
    if (user.id == null) return;
    await _db.collection(collection).doc(user.id).set(user.toJson());
  }

  Future<void> updateUser(UserModel user) async {
    if (user.id == null) return;
    await _db.collection(collection).doc(user.id).update(user.toJson());
  }

  Future<UserModel?> getUser(String uid) async {
    final doc = await _db.collection(collection).doc(uid).get();
    if (doc.exists) {
      return UserModel.fromDocumentSnapshot(doc);
    }
    return null;
  }
  
  Stream<UserModel?> streamUser(String uid) {
    return _db.collection(collection).doc(uid).snapshots().map((doc) {
      if (doc.exists) return UserModel.fromDocumentSnapshot(doc);
      return null;
    });
  }

  Future<List<UserModel>> getAllUsers() async {
    final query = await _db.collection(collection).get();
    return query.docs.map((doc) => UserModel.fromDocumentSnapshot(doc)).toList();
  }
}
