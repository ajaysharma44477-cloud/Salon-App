import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferncehelper {
  static String useridkey = "USERIDKEY";
  static String usernamekey = "USERNAMEKEY";
  static String useremailkey = "USEREMAILKEY";
  static String userrolekey = "USERROLEKEY";
  static String userloggedinkey = "USERLOGGEDINKEY";

  // 🔹 Save Data
  Future<bool> saveuserid(String userid) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(useridkey, userid);
  }

  Future<bool> saveusername(String username) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(usernamekey, username);
  }

  Future<bool> saveuseremail(String useremail) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(useremailkey, useremail);
  }

  Future<bool> saveuserrole(String userrole) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(userrolekey, userrole);
  }

  // 🔹 Auto-login flag
  Future<bool> saveUserLoggedIn(bool isLoggedIn) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setBool(userloggedinkey, isLoggedIn);
  }

  // 🔹 Get Data
  Future<String?> getuserid() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(useridkey);
  }

  Future<String?> getusername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(usernamekey);
  }

  Future<String?> getuseremail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(useremailkey);
  }

  Future<String?> getuserrole() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(userrolekey);
  }

  Future<bool> getUserLoggedIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(userloggedinkey) ?? false;
  }

  // 🔹 Logout / Clear data
  Future<void> clearUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
