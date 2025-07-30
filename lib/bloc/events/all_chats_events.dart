abstract class AllChatsEvent {}
class FetchAllChatsEvent extends AllChatsEvent {}
class CreateChatEvent extends AllChatsEvent {
  final String chatId;
  final String userId;

  CreateChatEvent({required this.chatId, required this.userId});
}