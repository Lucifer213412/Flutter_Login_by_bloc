import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/logics/all_chats_bloc.dart';
import '../../bloc/states/all_chats_state.dart';
import '../../data/models/chatscreen_model.dart'; 
import '../widgets/messagebubble.dart';

class Chatscreen2 extends StatefulWidget {
  final Userdata? user;
  final ChatscreenModel? chat;

  const Chatscreen2({super.key, this.user, this.chat});

  @override
  State<Chatscreen2> createState() => _Chatscreen2State();
}

class _Chatscreen2State extends State<Chatscreen2> {
  TextEditingController messageController = TextEditingController();
  List<MessageModel> chats = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('Chat with ${widget.chat!.receiversEmail}'),
        backgroundColor: Colors.deepPurple.withValues(red: 0.9, blue: 0.9),
        elevation: 5,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2EBF2), Color(0xFF81D4FA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('messagesInfo')
              .doc(widget.chat!.chatId)
              .collection('messages')
              .orderBy('time', descending: false)
              .snapshots(),
          builder: (context, asyncSnapshot) {
            if (!asyncSnapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final docs = asyncSnapshot.data!.docs;
            final messages = docs
                .map((doc) => MessageModel.fromFirestore(doc, null))
                .toList();

            chats = messages;

            return Padding(
              padding: const EdgeInsets.fromLTRB(12, 80, 12, 12),
              child: Column(
                children: [
                  BlocConsumer<AllChatsBloc, AllChatsState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      return Expanded(
                        child: ListView.builder(
                          itemCount: chats.length,
                          itemBuilder: (context, index) {
                            final messageinfo = chats[index];
                            final isMine = messageinfo.senderId ==
                                FirebaseAuth.instance.currentUser!.uid;
                            return Messagebubble(
                              message: messageinfo.message,
                              isMine: isMine,
                              time: messageinfo.timestamp.toString(),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  _buildMessageInputBar(context),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMessageInputBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(red: 0.9, green: 0.9, blue: 0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: messageController,
              decoration: InputDecoration(
                hintText: 'Type a message...',
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: _sendMessage,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(12),
              elevation: 4,
            ),
            child: const Icon(Icons.send, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Future<void> _sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty) {
      return;
    }

    final timestamp = DateTime.now();
    final currentUser = FirebaseAuth.instance.currentUser!;

    await FirebaseFirestore.instance
        .collection('messagesInfo')
        .doc(widget.chat!.chatId)
        .collection('messages')
        .doc('${timestamp.millisecondsSinceEpoch}')
        .set({
      'message': text,
      'sender': currentUser.email,
      'receiver': widget.chat!.receiversEmail,
      'time': timestamp.toIso8601String(),
      'isRead': false,
      'senderId': currentUser.uid,
      'receiverId': widget.chat!.receiverId,
    });
    messageController.clear();
  }
}
