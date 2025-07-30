import 'package:flutter_bloc/flutter_bloc.dart';
import '../events/all_chats_events.dart';
import '../states/all_chats_state.dart';
import '../../data/repositories/login_firebase_repository.dart';

class AllChatsBloc extends Bloc<AllChatsEvent, AllChatsState> {
  LoginFirebaseRepository loginFirebaseRepository = LoginFirebaseRepository();
  MessagesRepository messagesRepository = MessagesRepository();
  ChatsRepository chatsRepository = ChatsRepository();

  AllChatsBloc() : super(AllChatsInitial()) {
    on<FetchAllChatsEvent>((event, emit) async {
      emit(
        AllChatsInitial(
          chats: await chatsRepository.fetchAllChats(),
          users: await loginFirebaseRepository.fetchAllUsers(),
          isLoading: false,
        ),
      );
    });
  

  on<CreateChatEvent>((event, emit) async {
  //     try {
  //       await chatsRepository.createChat(event.chatId, event.userId);
  //       emit(ChatCreated());
  //     } catch (e) {
  //       emit(AllChatsError(message: e.toString()));
  //     }
    });
  }
}
  // final ChatsRepository chatsRepository;

  // AllChatsBloc({required this.chatsRepository}) : super(AllChatsInitial());

  // @override
  // Stream<AllChatsState> mapEventToState(AllChatsEvent event) async* {
  //   if (event is FetchAllChatsEvent) {
  //     yield AllChatsLoading();
  //     try {
  //       final chats = await chatsRepository.fetchChats();
  //       yield AllChatsLoaded(chats: chats);
  //     } catch (e) {
  //       yield AllChatsError(message: e.toString());
  //     }
  //   } else if (event is CreateChatEvent) {
  //     try {
  //       await chatsRepository.createChat(event.chatId, event.userId);
  //       yield ChatCreated();
  //     } catch (e) {
  //       yield AllChatsError(message: e.toString());
  //     }
  //   }
  // }



