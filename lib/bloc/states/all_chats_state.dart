import 'package:login_project_by_bloc/data/models/chatscreen_model.dart';

abstract class AllChatsState {}

class AllChatsInitial extends AllChatsState {
  List<ChatscreenModel> chats = [];
  List<Userdata> users = [];
  bool isLoading = true;
  AllChatsInitial({
    this.chats = const [],
    this.users = const [],
    this.isLoading = false,
  });
}

class AllChatsLoading extends AllChatsState {
  bool isLoading = true;
  AllChatsLoading({required this.isLoading});
}

class AllChatsLoaded extends AllChatsState {
  final List<ChatscreenModel> chats;
  final List<Userdata> users;

  AllChatsLoaded({required this.chats, required this.users});
}

class AllChatsError extends AllChatsState {
  final String message;

  AllChatsError({required this.message});
}
class UsersChatsState extends AllChatsState {
  final List<ChatscreenModel> chats;

  UsersChatsState({required this.chats});
}