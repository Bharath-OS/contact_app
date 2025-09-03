import 'package:shared_preferences/shared_preferences.dart';
import 'package:week12/AppStorage/keys.dart';

class LocalStorage {
  static SharedPreferences? _pref;

  static Future<SharedPreferences> get _instance async{
    _pref ??= await SharedPreferences.getInstance();
    return _pref!;
  }

  static Future<String> get getUserName async{
    final pref = await _instance;
    return pref.getString(StorageKey.nameKey) ?? "Guest";
  }
  static Future<String> get getEmail async{
    final pref = await _instance;
    return pref.getString(StorageKey.emailKey) ?? "guest@gmail.com";
  }
  static Future<String> get getPhoneNumber async{
    final pref = await _instance;
    return pref.getString(StorageKey.phoneKey) ?? "9999999999";
  }

  static Future<void> saveData({required String name,required String email,required String phone})async{
    await setName(name);
    await setEmail(email);
    await setPhoneNumber(phone);
  }
  static Future<void> setName(String name)async{
    final pref = await _instance;
    await pref.setString(StorageKey.nameKey, name);
  }
  static Future<void> setEmail(String email)async{
    final pref = await _instance;
    await pref.setString(StorageKey.emailKey, email);
  }
  static Future<void> setPhoneNumber(String phone)async{
    final pref = await _instance;
    await pref.setString(StorageKey.phoneKey, phone);
  }

  static Future<bool> get checkRegistered async{
    final pref = await _instance;
    return pref.getBool(StorageKey.registerKey) ?? false;
  }

  static Future<void> setRegistered(bool value) async{
    final pref = await _instance;
    await pref.setBool(StorageKey.registerKey, value);
  }

  static Future<void> setLogin(bool value)async{
    final pref = await _instance;
    await pref.setBool(StorageKey.loginKey, value);
  }

  static Future<bool> get isLoggedIn async{
    final pref = await _instance;
    return pref.getBool(StorageKey.loginKey) ?? false;
  }
}
