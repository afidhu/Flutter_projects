import 'package:flutter/material.dart';
import 'package:flutter_getx1/pages/home.dart';
import 'package:get/get.dart';

void main(){
  return runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: HomeScreen(),
    );
  }
}
