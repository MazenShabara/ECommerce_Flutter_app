import 'package:flutter/material.dart';
import 'package:section4/custom_drawer.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});
  static String id = "/favorite";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text("Favorite Screen", style: TextStyle(fontSize: 30)),
      ),
      drawer: CustomDrawer(),
    );
  }
}
