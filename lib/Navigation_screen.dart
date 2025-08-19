// ignore: file_names
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:section4/screens/Card_screen.dart';
import 'package:section4/screens/favorites_screen.dart';
import 'package:section4/screens/homescreen.dart';
import 'package:section4/screens/profile_screen.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});
  static String id = '/navBottom';
  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

int pageIndex = 0;
List<Widget> pages = [
  HomeScreen(),
  CardScreen(),
  FavoriteScreen(),
  ProfileScreen(),
];

class _NavigationScreenState extends State<NavigationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: pageIndex, children: pages),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.qr_code, color: Colors.white),
        backgroundColor: const Color.fromARGB(255, 148, 33, 25),
      ),
      // عشان تيجي عندي ف النص
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: [
          CupertinoIcons.home,
          CupertinoIcons.cart,
          CupertinoIcons.square_favorites,
          CupertinoIcons.person,
        ],
        inactiveColor: Colors.black.withOpacity(0.5),
        activeColor: const Color.fromARGB(255, 148, 33, 25),
        gapLocation: GapLocation.center,
        leftCornerRadius: 20,
        rightCornerRadius: 20,
        iconSize: 25,
        notchSmoothness: NotchSmoothness.softEdge,
        activeIndex: pageIndex,
        onTap: (index) {
          pageIndex = index;
          setState(() {});
        },
      ),
      // drawer: CustomDrawer(),
    );
  }
}
