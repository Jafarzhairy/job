import 'package:get/get.dart';
import 'package:job/view/Item.dart';

class ControllerCart extends GetxController {
  int counter = 0;
  double totalPrice = 0;
  List<Item> myCart = [];
  void addItem(Item pro) {
    counter++;
    totalPrice += pro.Price!;
    myCart.add(pro);
    update();
  }
  void removeItem(Item pro) {
    counter--;
    totalPrice -= pro.Price!;
    myCart.remove(pro);
    update();
  }
}
