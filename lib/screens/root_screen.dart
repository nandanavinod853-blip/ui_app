import 'package:flutter/material.dart';
import 'package:ui_app/screens/cart_screen.dart';
import 'package:ui_app/screens/favorite_screen.dart';
import 'package:ui_app/screens/home_screen.dart';
import 'package:ui_app/screens/profile_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {

  int selectedIndex = 0;

  List<Widget> pages = [HomeScreen(),FavoriteScreen(),CartScreen(),ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
          onTap: (index){
          setState(() {
            selectedIndex = index;
          });
          },
          selectedItemColor: Color(0xffe05353),
          type: BottomNavigationBarType.fixed,
          items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border),label: "Favourites"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: "Cart"),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
      ]),
    );
  }
}
