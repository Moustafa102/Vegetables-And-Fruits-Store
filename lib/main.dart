import 'package:flutter/material.dart';
import 'package:store_vegetabels/features/profile/profile_page.dart';
import 'package:store_vegetabels/features/orders/tab_bar.dart';
import 'package:store_vegetabels/features/splash_screen/splashScreen.dart';
import 'NavBar/home_nav.dart';
import 'features/Home/home_page.dart';
import 'features/categories/categories_page.dart';
import 'features/cart/view.dart';
import 'features/widgets/cart_item.dart';
import 'features/widgets/deals_item.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

      ),
      home: Splashscreen(),
    );
  }
}


