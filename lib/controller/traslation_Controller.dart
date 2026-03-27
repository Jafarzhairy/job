import 'package:flutter/cupertino.dart' show Locale;
import 'package:get/get.dart';
import 'package:job/controller/share.dart';

class TraslationController extends GetxController {

 static Locale initLang =
      Share.getinfo(key: "lang") == null
          ? Get.deviceLocale!
          : Locale(Share.getinfo(key: "lang") as String );

  void exchangeLang({required String langCode}) {
    Locale locale = Locale(langCode);
    Share.store(key: "lang", value: langCode);
    Get.updateLocale(locale);
  }
}