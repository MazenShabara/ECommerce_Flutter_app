import 'package:flutter/material.dart';
import 'package:section4/Navigation_screen.dart';
import 'package:section4/log_in.dart';
import 'package:section4/screens/Card_screen.dart';
import 'package:section4/screens/favorites_screen.dart';
import 'package:section4/screens/homescreen.dart';
import 'package:section4/screens/profile_screen.dart';
import 'package:section4/splashScreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => SplashScreen(), //
        '/login': (context) => LoginScreen(), //
        NavigationScreen.id: (context) => NavigationScreen(),
        HomeScreen.id: (context) => HomeScreen(),
        CardScreen.id: (context) => CardScreen(),
        FavoriteScreen.id: (context) => FavoriteScreen(),
        ProfileScreen.id: (context) => ProfileScreen(),
      },
      debugShowCheckedModeBanner: false,
      // home: NavigationScreen(),
    );
  }
}
