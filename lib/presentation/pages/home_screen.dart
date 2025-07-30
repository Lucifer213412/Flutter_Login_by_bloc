import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_project_by_bloc/bloc/logics/all_chats_bloc.dart';
import 'package:login_project_by_bloc/bloc/states/all_chats_state.dart';
import 'package:login_project_by_bloc/data/models/chatscreen_model.dart';
import 'package:login_project_by_bloc/presentation/pages/chatscreen2.dart';
import '../../bloc/events/all_chats_events.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'new_users_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // try{
    //   final querySnapshot = await FirebaseFirestore.instance
    //       .collection('messagesInfo')
    //       .doc(chatId)
    //       .collection('messages')
    //       .get();
    // }catch (e) {
    //   print('Error fetching messages: $e');
    // }
    // try{
    //  final querySnapshot = await FirebaseFirestore.instance
    //       .collection('users')
    //       .get();
    // }catch (e) {
    //   print('Error fetching messages: $e');
    // }

    BlocProvider.of<AllChatsBloc>(context).add(FetchAllChatsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(title: Text('Home'),
      actions: [
        IconButton(
          icon: Icon(Icons.chat),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewUsersList(),
              ),
            );
          },
        ),
      ],
      
      ),
      body: Column(
        children: [
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('messagesInfo')
                .snapshots(),
            builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(child: Text("No messages found."));
              }

              final messages =
                  snapshot.data!.docs
                      as List<QueryDocumentSnapshot<Map<String, dynamic>>>;
              if (messages.isEmpty) {
                return Center(child: Text("No messages found."));
              }
              final chatss = messages.map((doc) {
                return ChatscreenModel.fromFirestore(doc, null);
              }).toList();

              return BlocBuilder<AllChatsBloc, AllChatsState>(
                builder: (context, state) {
                  if (state is AllChatsInitial) {
                    final chats = chatss;

                    if (state.isLoading) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (chats.isEmpty) {
                      return Center(child: Text('No chats available'));
                    }
                  } else {
                    return Center(child: Text('Error loading chats'));
                  }
                  final initiatedChats = chatss.where((chatScreenModel) {
                    return chatScreenModel.sendersId ==
                            FirebaseAuth.instance.currentUser!.uid ||
                        chatScreenModel.receiverId ==
                            FirebaseAuth.instance.currentUser!.uid;
                    //  ||
                    // chatScreenModel.receiversEmail ==
                    //     FirebaseAuth.instance.currentUser!.email;
                  }).toList();
                  return Expanded(
                    child: ListView.separated(
                      separatorBuilder: (context, index) => Divider(),
                      itemCount: initiatedChats.length,
                      itemBuilder: (context, index) {
                        bool checkreciver =
                            (initiatedChats[index].receiverId ==
                            FirebaseAuth.instance.currentUser!.uid);
                        var receiver = checkreciver
                            ? initiatedChats[index].sendersEmail
                            : initiatedChats[index].receiversEmail;

                        return Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                          ),

                          child: ListTile(
                            tileColor: Colors.white60,
                            title: Text(
                              '$receiver',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              initiatedChats[index].lastMessage!,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            trailing: Text('33'),
                            onTap: () {
                              final chatOfUser = initiatedChats.where((
                                chatScreenModel,
                              ) {
                                return chatScreenModel.sendersEmail ==
                                        FirebaseAuth
                                            .instance
                                            .currentUser!
                                            .email &&
                                    chatScreenModel.receiversEmail ==
                                        state.chats[index].receiversEmail;
                              }).toList();

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (newcontext) => BlocProvider.value(
                                    value: BlocProvider.of<AllChatsBloc>(
                                      context,
                                    ),
                                    child: Chatscreen2(
                                      chat: initiatedChats[index],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          ),

          // Align(
          //   alignment: Alignment.bottomCenter,
          //   child: ElevatedButton(
          //     onPressed: () {
             
          //     },
          //     style: ElevatedButton.styleFrom(
          //       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          //     ),
          //     child: Text('Start a New chat', style: TextStyle(fontSize: 30)),
          //   ),
          // ),
        ],
      ),
    );
  }
}
