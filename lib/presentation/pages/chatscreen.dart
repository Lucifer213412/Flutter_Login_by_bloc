import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import 'package:login_project_by_bloc/data/models/chatscreen_model.dart';
import 'package:login_project_by_bloc/data/repositories/login_firebase_repository.dart';
import 'package:login_project_by_bloc/presentation/widgets/messagebubble.dart';

class Chatscreen extends StatefulWidget {
  final Userdata? user;
  final dynamic chat;
  // final String uuid;
  final uuid = Uuid().v4();

    Chatscreen({
    super.key,
    this.user,
    this.chat,
    // this.uuid
  }) ;

  @override
  State<Chatscreen> createState() => _ChatscreenState();
}

class _ChatscreenState extends State<Chatscreen> {
  TextEditingController messageController = TextEditingController();
  MessagesRepository loginFirebaseRepository = MessagesRepository();
  List<MessageModel> chats = [];
  @override
  void initState() {
    super.initState();
    debugPrint('Chat screen initialized for user: ${widget.user?.email}');
    // fetchMessages();
  }

  // Future<void> fetchMessages() async {
    
  //   debugPrint('Fetching messages for user: ${widget.user?.email}');
  //   debugPrint('Fetching messages for chat ID: ${widget.uuid}');
  //   final messages = await loginFirebaseRepository.afetchMessages(
  //     '${FirebaseAuth.instance.currentUser!.uid}_${widget.user!.userId}',
  //   );
  //   setState(() {
  //     chats = messages;
  //     // print(messages);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.amber.shade300,
      appBar: AppBar(title: Text('Chat of ${widget.user!.email} ')),
      body: StreamBuilder(
        
        stream: FirebaseFirestore.instance
            .collection('messagesInfo')
            .doc(widget.uuid)
            .collection('messages')
            .orderBy('time', descending: true)
            .snapshots(),
        builder: (context, asyncSnapshot) {
              if (!asyncSnapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (asyncSnapshot.hasError) {
            return Center(child: Text('Error: ${asyncSnapshot.error}'));
          }
          final querySnapshot =
              asyncSnapshot.data as QuerySnapshot<Map<String, dynamic>>;
              
              final messages = querySnapshot.docs.map((doc) {
                return MessageModel.fromFirestore(doc, null);
              }).toList();
   
          chats = messages;
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: chats.length,
                    itemBuilder: (context, index) {
                      final messageinfo = chats[index];
                      if (messageinfo.senderId ==
                          FirebaseAuth.instance.currentUser!.uid) {
                        return Messagebubble(
                          message: messageinfo.message,
                          isMine: true,
                          time: messageinfo.timestamp,
                        );
                      }
                      // Display message from other user
                      return Messagebubble(
                        message: messageinfo.message,
                        isMine: false,
                        time: messageinfo.timestamp,
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            textInputAction: TextInputAction.send,
                            controller: messageController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Type a message',
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                         
                             FirebaseFirestore.instance
                              .collection('messagesInfo')
                              .doc(
                                widget.uuid,
                              )
                              .set({
                                'chatId': 
                                    widget.uuid,
                                'senderId': FirebaseAuth.instance.currentUser!.uid,
                                'receiverId': widget.user!.userId,
                                
                                'senderEmail':
                                    FirebaseAuth.instance.currentUser!.email,
                                'receiverEmail': widget.user!.email,
                                'senderName':
                                    FirebaseAuth.instance.currentUser!.displayName,
                                'receiverName': widget.user!.name,
                                'chatName': widget.user!.email,
                                'lastMessage': '',
                                'lastMessageTime': Timestamp.now(),
                                'isRead': false,
                                'isGroup': false,
                              })
                              .then(
                                (value) => debugPrint('Chat created successfully'),
                              );
          
                            FirebaseFirestore.instance
                                .collection('messagesInfo')
                                .doc(
                                  widget.uuid,
                                )
                                .collection('messages')
                                .doc('${DateTime.now().millisecondsSinceEpoch}')
                                .set({
                                  'message': messageController.text,
                                  'sender':
                                      FirebaseAuth.instance.currentUser!.email,
                                  'receiver': widget.user!.email,
                                  'time': DateTime.now().toIso8601String(),
                                  'isRead': false,
                                  'senderId':
                                      FirebaseAuth.instance.currentUser!.uid,
                                  'receiverId': widget.user!.userId,
                                });
                            messageController.clear();
                          },
                          child: Text('Send'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}
