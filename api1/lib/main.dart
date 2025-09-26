import 'package:api1/screens/homeScreen.dart';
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
          title: Text('API CALLS'),
          centerTitle: true,
        ),
      body: HomeScreenS(),
      ),
    );
  }
}
