import 'package:flutter/material.dart';
import 'package:section4/screens/Card_screen.dart';
import 'package:section4/screens/favorites_screen.dart';
import 'package:section4/screens/homescreen.dart';
import 'package:section4/screens/profile_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.all(0),
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("Mazen Shabara"),
            accountEmail: Text("mazenshabara53@gmail.com"),
            currentAccountPicture: ClipOval(
              child: CircleAvatar(
                child: Image.asset(
                  "assets/mazen.jpg",
                  fit: BoxFit.cover,
                  width: 70,
                  height: 100,
                ),
              ),
            ),

            decoration: BoxDecoration(
              color: const Color.fromARGB(141, 19, 2, 2),
              borderRadius: BorderRadius.circular(7),
            ),
          ),
          // home
          ListTile(
            leading: Icon(Icons.home),
            title: Text("home"),
            onTap: () {
              Navigator.pushNamed(context, HomeScreen.id);
            },
          ),

          // cart
          ListTile(
            leading: Icon(Icons.shopping_cart),
            title: Text("Cart"),
            onTap: () {
              Navigator.pushNamed(context, CardScreen.id);
            },
          ),

          // favorite
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text("Favorite"),
            onTap: () {
              Navigator.pushNamed(context, FavoriteScreen.id);
            },
          ),

          // profile
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Profile"),
            onTap: () {
              Navigator.pushNamed(context, ProfileScreen.id);
            },
          ),
          Divider(thickness: 3),

          // logout
          ListTile(
            leading: Icon(Icons.logout),
            title: Text("Logout"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
