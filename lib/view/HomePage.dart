import 'package:flutter/material.dart';
import 'package:job/controller/Controller_cart.dart';
import 'package:job/controller/traslation_Controller.dart';
import 'package:job/view/Item.dart';
import 'package:get/get.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Item> items = [
    Item(name: "samsung", price: 1200),
    Item(name: "phone", price: 1200),
    Item(name: "sam", price: 1200),
  ];
  @override
  Widget build(BuildContext context) {
    ControllerCart ca = Get.find();
    TraslationController tran = Get.find();
    return Scaffold(
      appBar: AppBar(
        title: Text("1".tr),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(("/Carte"),);
            },
            icon: Icon(Icons.shopping_cart),
          ),
          GetBuilder<ControllerCart>(
            builder: (controller) => Padding(
              padding: EdgeInsetsGeometry.all(10),
              child: Text("${ca.counter}"),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text("${items[index].name}"),
                    subtitle: Text("${items[index].Price}"),
                    trailing: IconButton(
                      onPressed: () {
                        ca.addItem(items[index]);
                      },
                      icon: Icon(Icons.add),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 50),
            Container(
              height: 60,
              width: 100,
              child: Center(
                child: MaterialButton(
                  onPressed: () {
                    tran.exchangeLang(langCode: "ar");
                  },
                  child: Text("to arabic"),
                ),
              ),
            ),
            SizedBox(height: 50),
            Container(
              height: 60,
              width: 100,
              child: Center(
                child: MaterialButton(
                  onPressed: () {
                    tran.exchangeLang(langCode: "en");
                  },
                  child: Text("to english"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
