import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job/controller/Controller_cart.dart';

class cart extends StatelessWidget {
  const cart({super.key});

  @override
  Widget build(BuildContext context) {
    ControllerCart ca = Get.find();
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("2".tr))),
      body: GetBuilder<ControllerCart>(
   
        builder: (controller) => ListView.builder(
          itemCount: ca.myCart.length,
          itemBuilder: (context, index) {
            return  Card(
                  child: ListTile(
                    title: Text("${ca.myCart[index].name}"),
                    subtitle: Text("${ca.myCart[index].Price}"),
                    trailing: IconButton(
                      onPressed: () {
                        ca.removeItem(ca.myCart[index]);
                      },
                      icon: Icon(Icons.add),
                    ),
                  ),
                );
              
            
          },
        )
      ),
    );
  }
}
