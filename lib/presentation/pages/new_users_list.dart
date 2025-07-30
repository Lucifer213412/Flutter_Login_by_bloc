// import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:login_project_by_bloc/data/models/chatscreen_model.dart';
import 'package:login_project_by_bloc/data/repositories/login_firebase_repository.dart';
import 'package:login_project_by_bloc/presentation/pages/chatscreen.dart';

final db = FirebaseFirestore.instance;

class NewUsersList extends StatefulWidget {
  const NewUsersList({super.key});

  @override
  State<NewUsersList> createState() => _NewUsersListState();
}

class _NewUsersListState extends State<NewUsersList> {
  LoginFirebaseRepository loginFirebaseRepository = LoginFirebaseRepository();
  ChatsRepository chatsRepository = ChatsRepository();
  List<Userdata> users = [];
  List<Userdata> unchatedusers = [];
  List<ChatscreenModel> chats = [];
  List<ChatscreenModel> alChats = [];

  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    final allChats = await chatsRepository.fetchAllChats();
    debugPrint('All chats fetched: ${allChats.length}');
    final fetchedUsers = await loginFirebaseRepository.fetchAllUsers();
    debugPrint('Fetched users: ${fetchedUsers.length}');

    setState(() {
      users = fetchedUsers;
      isLoading = false;
      alChats = allChats;
      unchatedusers = fetchUnchatedUsers();
    });
  }

  List<Userdata> fetchUnchatedUsers() {

   

    final Set<String?> chatUserIds = {
      
      for (var chat in alChats) 
      if(chat.sendersId == FirebaseAuth.instance.currentUser!.uid ||chat.receiverId == FirebaseAuth.instance.currentUser!.uid)
        
      ...[chat.sendersId, chat.receiverId],
    };
    for (var user in users) {
      if (!chatUserIds.contains(user.userId)) {
        unchatedusers.add(user);
      }
    }
    return unchatedusers;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      appBar: AppBar(title: Text('New Chats')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: unchatedusers.length,
                itemBuilder: (context, index) {
                  final unChattedUser = unchatedusers[index];
                  return InkWell(
                    onTap: () {
                      // FirebaseFirestore.instance
                      //     .collection('messagesInfo')
                      //     .doc(
                      //       '${FirebaseAuth.instance.currentUser?.uid}_${user.userId}',
                      //     )
                      //     .set({
                      //       'chatId':
                      //           '${FirebaseAuth.instance.currentUser!.uid}_${user.userId}',
                      //       'senderId': FirebaseAuth.instance.currentUser!.uid,
                      //       'receiverId': user.userId,

                      //       'senderEmail':
                      //           FirebaseAuth.instance.currentUser!.email,
                      //       'receiverEmail': user.email,
                      //       'senderName':
                      //           FirebaseAuth.instance.currentUser!.displayName,
                      //       'receiverName': user.name,
                      //       'chatName': user.email,
                      //       'lastMessage': '',
                      //       'lastMessageTime': Timestamp.now(),
                      //       'isRead': false,
                      //       'isGroup': false,
                      //     })
                      //     .then(
                      //       (value) => debugPrint('Chat created successfully'),
                      //     );
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Chatscreen(user: unChattedUser),
                        ),
                      );
                    },
                    child: ListTile(
                      title: Text(
                        '${unChattedUser.email}',
                      ),
                      subtitle: Text('${unChattedUser.password}'),
                      // trailing: Text('Uid = ${unChattedUser.userId}'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
