import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/route_manager.dart';
import 'package:job/controller/binding.dart';
import 'package:job/controller/share.dart';
import 'package:job/controller/translation.dart';
import 'package:job/controller/traslation_Controller.dart';
import 'package:job/view/HomePage.dart';
import 'package:job/view/cart.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Share.init;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      locale: TraslationController.initLang,
      debugShowCheckedModeBanner: false,
      translations: translation(),
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => Homepage()),
        GetPage(name: "/Carte", page: () => cart(),),
      ],
    );
  }
}
