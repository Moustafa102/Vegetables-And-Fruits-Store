import 'package:flutter/material.dart';

import '../features/Home/home_page.dart';
import '../features/cart/view.dart';
import '../features/categories/categories_page.dart';
import '../features/orders/tab_bar.dart';
import '../features/profile/profile_page.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int currentIndex=0;

  List<Widget> screens = [

    HomePage(),
    Category(showBackArow: false,),
    View_Screen(),
    TabBarScreen(),
    ProfilePage()

  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xfffff5e00),
        unselectedItemColor: Color(0xff603805),
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.playlist_add_check_rounded), label: "Order"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      body: screens[currentIndex],


    );
  }
}
