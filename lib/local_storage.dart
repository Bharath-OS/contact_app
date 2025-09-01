import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String name = "username";
  static const String isLogged = "isLogged";
  static late final SharedPreferences prefs;

  static Future<void> initialize()async{
    LocalStorage.prefs = await SharedPreferences.getInstance(); 
  }
  static Future<void> setName(String userName) async {
    await LocalStorage.prefs.setString(name, userName);
  }

  static Future<void> logUser(bool islogged) async{
    await LocalStorage.prefs.setBool(isLogged, islogged);
  }

  static Future<String> getName()async{
    return LocalStorage.prefs.getString(name) ?? "UserNameDefault";
  }
}
