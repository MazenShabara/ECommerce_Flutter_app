import 'package:flutter/material.dart';
import 'package:section4/custom_drawer.dart';

class ProfileScreen extends StatelessWidget {
  static String id = "/profile";

  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text("Profile Screen", style: TextStyle(fontSize: 30)),
      ),
      drawer: CustomDrawer(),
    );
  }
}
