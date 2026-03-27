import 'package:get/get.dart';
import 'package:job/controller/Controller_cart.dart';
import 'package:job/controller/traslation_Controller.dart';

class Binding implements Bindings {
  @override
  void dependencies() {
    Get.put(ControllerCart());
    Get.put(TraslationController());
  }
}
