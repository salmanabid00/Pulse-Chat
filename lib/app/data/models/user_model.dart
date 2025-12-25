import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String? id;
  String? name;
  String? email;
  String? photoUrl;
  bool? isOnline;
  DateTime? lastSeen;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.photoUrl,
    this.isOnline,
    this.lastSeen,
  });

  factory UserModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    // Handling data defensively
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return UserModel(
      id: doc.id,
      name: data['name'] as String?,
      email: data['email'] as String?,
      photoUrl: data['photoUrl'] as String?,
      isOnline: data['isOnline'] as bool?,
      lastSeen: data['lastSeen'] != null 
          ? (data['lastSeen'] as Timestamp).toDate() 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'isOnline': isOnline,
      'lastSeen': lastSeen,
    };
  }
}
