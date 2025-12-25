import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  String? id;
  String? senderId;
  String? text;
  String? imageUrl;
  DateTime? timestamp;
  bool? isRead;

  MessageModel({
    this.id,
    this.senderId,
    this.text,
    this.imageUrl,
    this.timestamp,
    this.isRead,
  });

  factory MessageModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return MessageModel(
      id: doc.id,
      senderId: data['senderId'],
      text: data['text'],
      imageUrl: data['imageUrl'],
      timestamp: (data['timestamp'] as Timestamp?)?.toDate(),
      isRead: data['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'senderId': senderId,
      'text': text,
      'imageUrl': imageUrl,
      'timestamp': timestamp,
      'isRead': isRead,
    };
  }
}
