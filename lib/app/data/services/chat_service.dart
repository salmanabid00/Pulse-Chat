import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/chat_room_model.dart';
import '../models/message_model.dart';
import 'auth_service.dart';

class ChatService extends GetxService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get currentUserId => Get.find<AuthService>().currentUser.value!.uid;

  Stream<List<ChatRoomModel>> getChatRooms() {
    return _db
        .collection('chatRooms')
        .where('participants', arrayContains: currentUserId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((query) => query.docs.map((doc) => ChatRoomModel.fromDocumentSnapshot(doc)).toList());
  }

  Stream<List<MessageModel>> getMessages(String roomId) {
    return _db
        .collection('chatRooms')
        .doc(roomId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((query) => query.docs.map((doc) => MessageModel.fromDocumentSnapshot(doc)).toList());
  }

  Future<void> sendMessage(String roomId, String text, {String? imageUrl}) async {
    final message = MessageModel(
      senderId: currentUserId,
      text: text,
      imageUrl: imageUrl,
      timestamp: DateTime.now(),
      isRead: false,
    );

    // Add message
    await _db
        .collection('chatRooms')
        .doc(roomId)
        .collection('messages')
        .add(message.toJson());

    // Update Chat Room (Last Message)
    await _db.collection('chatRooms').doc(roomId).update({
      'lastMessage': text,
      'lastMessageTime': message.timestamp,
    });
  }

  Future<String> createOrGetChatRoom(String otherUserId) async {
    // Check if room exists
    // Ideally store room IDs in user or have a more robust query.
    // For MVP, we'll construct ID if we want deterministic IDs or query.
    // Deterministic ID: sort uids.
    List<String> userIds = [currentUserId, otherUserId];
    userIds.sort();
    String roomId = userIds.join('_');

    final doc = await _db.collection('chatRooms').doc(roomId).get();
    if (!doc.exists) {
      await _db.collection('chatRooms').doc(roomId).set({
        'participants': userIds,
        'lastMessage': '',
        'lastMessageTime': DateTime.now(),
        'unreadCount': 0,
      });
    }
    return roomId;
  }

  Future<String> createGroup(String name, List<String> userIds, {String? image}) async {
    final roomId = _db.collection('chatRooms').doc().id; // Auto-ID for groups
    
    // Add self
    if (!userIds.contains(currentUserId)) {
      userIds.add(currentUserId);
    }

    ChatRoomModel group = ChatRoomModel(
      id: roomId,
      participants: userIds,
      lastMessage: 'Group created',
      lastMessageTime: DateTime.now(),
      unreadCount: 0,
      isGroup: true,
      name: name,
      groupImage: image,
      adminIds: [currentUserId],
    );

    await _db.collection('chatRooms').doc(roomId).set(group.toJson());
    return roomId;
  }
}
