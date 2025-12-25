import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_model.dart';
import 'message_model.dart';

class ChatRoomModel {
  String? id;
  List<String>? participants;
  String? lastMessage;
  DateTime? lastMessageTime;
  int? unreadCount;
  
  // Group fields
  bool? isGroup;
  String? name;
  String? groupImage;
  List<String>? adminIds;
  
  // Local only
  UserModel? otherUser;

  ChatRoomModel({
    this.id,
    this.participants,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount,
    this.isGroup,
    this.name,
    this.groupImage,
    this.adminIds,
    this.otherUser,
  });

  factory ChatRoomModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return ChatRoomModel(
      id: doc.id,
      participants: List<String>.from(data['participants'] ?? []),
      lastMessage: data['lastMessage'],
      lastMessageTime: (data['lastMessageTime'] as Timestamp?)?.toDate(),
      unreadCount: data['unreadCount'] ?? 0,
      isGroup: data['isGroup'] ?? false,
      name: data['name'],
      groupImage: data['groupImage'],
      adminIds: List<String>.from(data['adminIds'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'participants': participants,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime,
      'unreadCount': unreadCount,
      'isGroup': isGroup,
      'name': name,
      'groupImage': groupImage,
      'adminIds': adminIds,
    };
  }
}
