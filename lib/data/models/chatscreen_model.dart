import 'package:cloud_firestore/cloud_firestore.dart';

class Userdata {
  final String? email;
  final String? userId;
  final String? password;
  final String? name;
  final String? phone;
  final String? address;
  final String? profilePic;
  final bool? emailVerified;
  final String? lastSignInTimestamp;
  final String? lastSignInLocation;
  final String? lastSignInProvider;
  final String? creationTimestamp;

  Userdata({
    this.email,
    this.userId,
    this.password,
    this.name,
    this.phone,
    this.address,
    this.profilePic,
    this.emailVerified,
    this.lastSignInTimestamp,
    this.lastSignInLocation,
    this.lastSignInProvider,
    this.creationTimestamp,
  });

  factory Userdata.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    return Userdata(
      email: (snapshot.data())?['email'],
      userId: (snapshot.data())?['uid'],
      password: (snapshot.data())?['password'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      if (email != null) 'email': email,
      if (userId != null) 'uid': userId,
      if (password != null) 'password': password,
    };
  }
}

class MessageModel {
  final String message;
  final String senderId;
  final String receiverId;
  final bool isRead;
  final String timestamp;

  MessageModel({
    required this.message,
    required this.senderId,
    required this.timestamp,
    required this.receiverId,
    required this.isRead,
  });

  factory MessageModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    return MessageModel(
      message: snapshot.data()?['message'] ?? '',
      senderId: snapshot.data()?['senderId'] ?? '',
      receiverId: snapshot.data()?['receiverId'] ?? '',
      timestamp: snapshot.data()?['time'] ,
      isRead: snapshot.data()?['isRead'] ?? 'false',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'message': message,
      'senderId': senderId,
      'time': timestamp,
      'receiverId': receiverId,
      'isRead': isRead,
    };
  }
}

class ChatscreenModel {
  final String? chatId;
  // final DateTime? time;
  final String ?userId;
  final String ?sendersEmail;
  final String ?receiversEmail;
  final String? lastMessage;
  final String? sendersId;
  final String? receiverId;

  ChatscreenModel({
     this.chatId,
    this.userId,
    // this.time,
    this.sendersEmail,
     this.receiversEmail,
    this.lastMessage,
    this.sendersId,
    this.receiverId,
  });

  factory ChatscreenModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    return ChatscreenModel(
      chatId: snapshot.data()?['chatId'] ?? '',
      userId: snapshot.data()?['userId'] ?? '',
      // time: snapshot.data()?['lastMessageTime'] ?? '',
      sendersEmail: snapshot.data()?['senderEmail'] ?? '',
      receiversEmail: snapshot.data()?['receiverEmail'] ?? '',
      lastMessage: snapshot.data()?['lastMessage'],
      sendersId: snapshot.data()?['senderId'],
      receiverId: snapshot.data()?['receiverId'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'chatId': chatId,
      'userId': userId,
      // 'lastMessageTime': time,
      'senderEmail': sendersEmail,
      'receiverEmail': receiversEmail,
      'senderId': sendersId,
      'receiverId': receiverId,
      'lastMessage': lastMessage,
    };
  }
}
