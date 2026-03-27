import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter/material.dart';

class Share {
  static  SharedPreferences? share;
  
  static Future<void> init() async {
    share = await SharedPreferences.getInstance();
  }

  static Future<void> store({
    required String key,
    required String value,
  }) async {
    await share!.setString(key, value);
  }

    static String? getinfo({required String key})  {
      return share?.getString(key);
    }
  }
