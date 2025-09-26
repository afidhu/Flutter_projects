import 'package:api2/pages/addpage.dart';
import 'package:api2/pages/readPage.dart';
import 'package:api2/screens/homeScreen.dart';
import 'package:api2/screens/homeScreen2.dart';
import 'package:flutter/material.dart';

void main(){
  return runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('API CALL'),
          centerTitle: true,
        ),
        // body: MyHomeScreen(),
        // body: MyHomeScreen2(),
        // body: AddPage(),
        body: ReadPage(),
      ),
    );
  }
}
