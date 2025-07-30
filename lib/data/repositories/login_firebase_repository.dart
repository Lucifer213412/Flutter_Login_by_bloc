import 'package:login_project_by_bloc/data/models/chatscreen_model.dart';
import 'package:login_project_by_bloc/data/providers/authentication_services.dart';

class LoginFirebaseRepository {
  final LoginFirebaseService _loginFirbaseService;
  LoginFirebaseRepository({LoginFirebaseService? service})
    : _loginFirbaseService = service ?? LoginFirebaseService();

  Future<Userdata?> loginWithEmailPassword(String email, String pass) {
    return _loginFirbaseService.loginPageServices(email, pass);
  }

  Future<Userdata?> aloginWithEmailPassword(String email, String pass) {
    return _loginFirbaseService.loginPageServices(email, pass);
  }

  Future<List<Userdata>> fetchAllUsers() {
    return _loginFirbaseService.fetchAllUsers();
  }
}

class MessagesRepository {
  final LoginFirebaseService _loginFirbaseService;

  MessagesRepository({LoginFirebaseService? service})
    : _loginFirbaseService = service ?? LoginFirebaseService();


  Future<List<MessageModel>> afetchMessages(String chatId) {
    return _loginFirbaseService.fetchMessages(chatId);
  }
}

class ChatsRepository {
  final LoginFirebaseService _loginFirbaseService;

  ChatsRepository({LoginFirebaseService? service})
    : _loginFirbaseService = service ?? LoginFirebaseService();

  Future<List<ChatscreenModel>> fetchAllChats() {
    return _loginFirbaseService.fetchingAllchats();
  }
}
