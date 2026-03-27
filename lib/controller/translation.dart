import 'package:get/route_manager.dart';

class translation implements Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    "ar": {"1": "الصفحة الرئيسية", "2": "السلة"},
    "en": {"1": "Home Page", "2": "Cart"},
  };
}
