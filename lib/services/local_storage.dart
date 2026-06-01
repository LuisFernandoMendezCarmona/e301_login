import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences prefs; //importar cuando ya se instale
static Future configPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }
}