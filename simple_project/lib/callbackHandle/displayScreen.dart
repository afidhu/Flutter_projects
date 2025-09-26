import 'package:flutter/material.dart';
import 'package:simple_project/callbackHandle/welcomePage.dart';
import 'homeScreen.dart';



class MyDisplayScreen extends StatefulWidget {
  const MyDisplayScreen({super.key});

  @override
  State<MyDisplayScreen> createState() => _MyDisplayScreenState();
}
class _MyDisplayScreenState extends State<MyDisplayScreen> {
  String name = '';

  void SetMyData(val) {
    setState(() {
      name = val;
    });
    Navigator.push(context,
        MaterialPageRoute(
          builder: (context)=>WelcomeScreen(name:name),
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 300,
      color: Colors.purple,
      child: Column(
        children: [
          MyHomePage(MyFunctionName: SetMyData),
          Center(child: Text('hello: $name')),

        ],
      ),
    );
  }
}
