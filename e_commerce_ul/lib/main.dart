import 'package:e_commerce_ul/pages/food_detail.dart';
import 'package:e_commerce_ul/pages/home.dart';
import 'package:e_commerce_ul/pages/onboard.dart';
import 'package:flutter/material.dart';

import 'Navigations/bottom.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home:Onboard()
      home: BottomNavigation(),
      // home: FoodDetail(),
    );
  }
}
