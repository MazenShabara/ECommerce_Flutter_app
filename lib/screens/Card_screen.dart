import 'package:flutter/material.dart';
import 'package:section4/custom_drawer.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  static String id = "/cart";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text("Cart Screen", style: TextStyle(fontSize: 30))),
      drawer: CustomDrawer(),
    );
  }
}
