import 'package:flutter/material.dart';
import 'package:todolist/screens/homeScreen.dart';

void main(){
  return runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // showSemanticsDebugger: true,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title:Text('Home Page',),
          centerTitle: true,
        ),
        body: Homescreen(),
      ),
    );
  }
}
