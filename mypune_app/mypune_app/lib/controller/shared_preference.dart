import 'package:shared_preferences/shared_preferences.dart';

class SessionData {
  static String? source; 

 
  static Future<void> storeSource(String sourceValue) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString('source', sourceValue);
  }

  
  static Future<String?> getSource() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('source');
  }

  
  static Future<void> clearSessionData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.remove('source');
  }
}
